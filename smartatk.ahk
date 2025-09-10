; made by @golden_sock 690573652718256150

characterX := 960
characterY := 540

#IncludeAgain "%A_ScriptDir%\lib\"

pToken := Gdip_Startup()
target1 := Gdip_BitmapFromBase64("iVBORw0KGgoAAAANSUhEUgAAAA4AAAAOCAYAAAAfSC3RAAAAAXNSR0IArs4c6QAAAARnQU1BAACxjwv8YQUAAAAJcEhZcwAADsMAAA7DAcdvqGQAAAAeSURBVDhPY/h/Nvs/OZgBXYBYPKoRDx7ViAfTXyMARkV1dxAKyzMAAAAASUVORK5CYII=")
target2 := Gdip_BitmapFromBase64("iVBORw0KGgoAAAANSUhEUgAAAAcAAAAHCAYAAADEUlfTAAAAAXNSR0IArs4c6QAAAARnQU1BAACxjwv8YQUAAAAJcEhZcwAADsMAAA7DAcdvqGQAAAGHaVRYdFhNTDpjb20uYWRvYmUueG1wAAAAAAA8P3hwYWNrZXQgYmVnaW49J++7vycgaWQ9J1c1TTBNcENlaGlIenJlU3pOVGN6a2M5ZCc/Pg0KPHg6eG1wbWV0YSB4bWxuczp4PSJhZG9iZTpuczptZXRhLyI+PHJkZjpSREYgeG1sbnM6cmRmPSJodHRwOi8vd3d3LnczLm9yZy8xOTk5LzAyLzIyLXJkZi1zeW50YXgtbnMjIj48cmRmOkRlc2NyaXB0aW9uIHJkZjphYm91dD0idXVpZDpmYWY1YmRkNS1iYTNkLTExZGEtYWQzMS1kMzNkNzUxODJmMWIiIHhtbG5zOnRpZmY9Imh0dHA6Ly9ucy5hZG9iZS5jb20vdGlmZi8xLjAvIj48dGlmZjpPcmllbnRhdGlvbj4xPC90aWZmOk9yaWVudGF0aW9uPjwvcmRmOkRlc2NyaXB0aW9uPjwvcmRmOlJERj48L3g6eG1wbWV0YT4NCjw/eHBhY2tldCBlbmQ9J3cnPz4slJgLAAAAF0lEQVQYV2M8m/b/PwMOwIQugAwGnSQAhb8DP+IVkCEAAAAASUVORK5CYII=")
#Warn All, Off ; sigma grindset

; this is honestly so stupid, it shouldnt work but it does
flowers_forward(pixels){
    return (529.48 - pixels) / 42.66
}
flowers_backward(pixels){
    return Abs((pixels - 529.57) / 55.10)
}
flowers_sideways(pixels){
    return Abs((906 - pixels) / 49.22 + 1)
}

moveToCoord(x,y){
    root2 := Sqrt(2)
    
    ; if y coord of target is within 15 pixels of characterY then just move right/left
    if Abs(y-characterY) <= 15{
        if x > characterX{
            direction := "right"
        }
        else{
            direction := "left"
        }
    }

    ; same as above but for X
    else if Abs(x-characterX) <= 15{
        if  y < characterY{
            direction := "top"
        }
        else{
            direction := "bottom"
        }
    }

    ; do i even need to explain anything
    else if y < characterY{
        if x > characterX{
            direction := "topright"
        }
        else if x < characterX{
            direction := "topleft"
        }
    }
    else if y > characterY{
        if x > characterX{
            direction := "bottomright"
        }
        else if x < characterX{
            direction := "bottomleft"
        }
    }
    if direction = "right"{
        nm_walk(flowers_sideways(x),'d')
    }
    else if direction = "left" {
        nm_walk(flowers_sideways(x),'a')
    }
    else if direction = "top" {
        nm_walk(flowers_forward(y),'w')
    }
    else if direction = "bottom" {
        nm_walk(flowers_backward(y),'s')
    }
    else if direction = "topleft" {
        ; calculate distance sideways and forward and then just use pythagorean theorem, self explanatory, everything below is the same but for other directions.
        sideways := flowers_sideways(x)
        forward := flowers_forward(y)
        if sideways > forward{
            nm_walk(forward*root2,'w','a')
            nm_walk(sideways-forward,'a')
        }
        else {
            nm_walk(sideways*root2,'w','a')
            nm_walk(forward-sideways,'w')
        }

    }
    else if direction = "topright" {
        sideways := flowers_sideways(x)
        forward := flowers_forward(y)
        if sideways > forward{
            nm_walk(forward*root2,'w','d')
            nm_walk(sideways-forward,'d')
        }
        else {
            nm_walk(sideways*root2,'w','d')
            nm_walk(forward-sideways,'w')
        }
    }
    else if direction = "bottomleft" {
        sideways := flowers_sideways(x)
        backward := flowers_backward(y)
        if sideways > backward{
            nm_walk(backward*root2,'s','a')
            nm_walk(sideways-backward,'a')
        }
        else {
            nm_walk(sideways*root2,'s','a')
            nm_walk(backward-sideways,'s')
        }
    }
    else if direction = "bottomright" {
        sideways := flowers_sideways(x)
        backward := flowers_backward(y)
        if sideways > backward{
            nm_walk(backward*root2,'s','d')
            nm_walk(sideways-backward,'d')
        }
        else {
            nm_walk(sideways*root2,'s','d')
            nm_walk(backward-sideways,'s')
        }
    }
}
; bottom 3 worst code oat. this works on hopes and prayers.
scanForTargets(*){
    success := false
    loop {
        Send("{" RotUp " 4}") ; , sleep 50
        Send("{o 5}")
        screen := Gdip_BitmapFromScreen()
        instances := Gdip_ImageSearch(screen, target1, &outputList,,,,,,,,0)
        instances2 := Gdip_ImageSearch(screen, target2, &outputList2,,,,,,,,0)
        if outputList {
            coords := []
            for k in StrSplit(trim(outputList), "`n") {
                i := StrSplit(k, ",")
                coords.push([i[1], i[2]])
            }
            closest := coords[1]
            minDistance := (coords[1][1] - characterX)**2 + (coords[1][2] - characterY)**2
            for coord in coords{
                x := coord[1]
                y := coord[2]
                distance := (x - characterX)**2 + (y - characterY)**2
                if distance < minDistance{
                    minDistance := distance
                    closest := coord
                }
                
            }
        }
        if outputList2 {

            coords2 := []
            for k in StrSplit(trim(outputList2), "`n") {
                i := StrSplit(k, ",")
                coords2.push([i[1], i[2]])
            }
            if !outputList {
                closest := coords2[1]
                minDistance := (coords2[1][1] - characterX)**2 + (coords2[1][2] - characterY)**2
            }
            for coord in coords2{
                x := coord[1]
                y := coord[2]
                distance := (x - characterX)**2 + (y - characterY)**2
                if distance < minDistance{
                    minDistance := distance
                    closest := coord
                }
                
            }
        }
        if outputList || outputList2 {
            x := closest[1]
            y := closest[2]
            moveToCoord(x,y)
            success := true
            continue
        }
        
        Gdip_DisposeImage(screen) ; those who know :cold_sweat:
        return success
    }
}
; nm_walk(5,"s") ts was bad idea
; if it works it works. if you dont like it, im open for suggestions.
loop 1 {
    nm_walk(3,'s')
    if scanForTargets(){
        break
    }
    nm_walk(1,'d')
    if scanForTargets(){
        break
    }
    nm_walk(3,'w')
    if scanForTargets(){
        break
    }
    nm_walk(1,'d')
    if scanForTargets(){
        break
    }
    nm_walk(3,'s')
    if scanForTargets(){
        break
    }
    nm_walk(1,'d')
    if scanForTargets(){
        break
    }
    nm_walk(3,'w')
    if scanForTargets(){
        break
    }
    nm_walk(1,'a')
    if scanForTargets(){
        break
    }
    nm_walk(3,'s')
    if scanForTargets(){
        break
    }
    nm_walk(1,'a')
    if scanForTargets(){
        break
    }
    nm_walk(3,'w')
    if scanForTargets(){
        break
    }
    nm_walk(1,'a')
    if scanForTargets(){
        break
    }
    nm_walk(3,'s')
    if scanForTargets(){
        break
    }
    nm_walk(1,'a')
    if scanForTargets(){
        break
    }
    nm_walk(3,'w')
    if scanForTargets(){
        break
    }
    nm_walk(1,'d')
    if scanForTargets(){
        break
    }
}
