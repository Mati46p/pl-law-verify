import PlLaw.Ext

/-! DU/2001/1382: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1382
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/49" => .obowiazujacy
  | "DU/1991/179" => .obowiazujacy
  | "DU/1991/408" => .uchylony
  | "DU/1991/452" => .uchylony
  | "DU/1992/315" => .uchylony
  | "DU/1993/211" => .obowiazujacy
  | "DU/1993/249" => .uchylony
  | "DU/1993/68" => .uchylony
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/682" => .uchylony
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1997/1041" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/369" => .uchylony
  | "DU/1997/468" => .uchylony
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/661" => .obowiazujacy
  | "DU/1997/681" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1115" => .obowiazujacy
  | "DU/1998/1116" => .obowiazujacy
  | "DU/1998/575" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/756" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/929" => .uchylony
  | "DU/1999/1236" => .uchylony
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/255" => .uchylony
  | "DU/1999/439" => .uchylony
  | "DU/1999/483" => .uchylony
  | "DU/1999/636" => .obowiazujacy
  | "DU/1999/700" => .uchylony
  | "DU/1999/729" => .obowiazujacy
  | "DU/1999/777" => .uchylony
  | "DU/1999/778" => .obowiazujacy
  | "DU/1999/802" => .uchylony
  | "DU/1999/928" => .uchylony
  | "DU/1999/935" => .uchylony
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/1056" => .obowiazujacy
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2000/1193" => .obowiazujacy
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/1311" => .uchylony
  | "DU/2000/1314" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/230" => .uchylony
  | "DU/2000/28" => .uchylony
  | "DU/2000/489" => .uchylony
  | "DU/2000/550" => .uchylony
  | "DU/2000/599" => .uchylony
  | "DU/2000/718" => .obowiazujacy
  | "DU/2000/816" => .obowiazujacy
  | "DU/2000/852" => .uchylony
  | "DU/2000/948" => .obowiazujacy
  | "DU/2001/1050" => .uchylony
  | "DU/2001/1083" => .uchylony
  | "DU/2001/1116" => .obowiazujacy
  | "DU/2001/1193" => .uchylony
  | "DU/2001/1207" => .uchylony
  | "DU/2001/1229" => .uchylony
  | "DU/2001/1350" => .uchylony
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2001/1367" => .uchylony
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/1380" => .uchylony
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/320" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2001/45" => .obowiazujacy
  | "DU/2001/473" => .uchylony
  | "DU/2001/475" => .uchylony
  | "DU/2001/539" => .obowiazujacy
  | "DU/2001/634" => .uchylony
  | "DU/2001/636" => .obowiazujacy
  | "DU/2001/64" => .obowiazujacy
  | "DU/2001/761" => .obowiazujacy
  | "DU/2001/811" => .obowiazujacy
  | "DU/2001/84" => .uchylony
  | "DU/2001/954" => .uchylony
  | "DU/2001/961" => .obowiazujacy
  | "DU/2001/969" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨10, "DU/1993/211"⟩, ⟨10, "DU/1996/496"⟩, ⟨10, "DU/1997/152"⟩, ⟨10, "DU/1997/272"⟩, ⟨10, "DU/1997/554"⟩, ⟨10, "DU/1997/770"⟩, ⟨10, "DU/1998/668"⟩, ⟨10, "DU/1999/778"⟩, ⟨10, "DU/2000/136"⟩, ⟨10, "DU/2000/1056"⟩, ⟨10, "DU/2000/1268"⟩, ⟨12, "DU/1998/668"⟩, ⟨12, "DU/1998/756"⟩, ⟨12, "DU/1999/778"⟩, ⟨12, "DU/2000/136"⟩, ⟨12, "DU/2000/1268"⟩, ⟨12, "DU/2001/320"⟩, ⟨12, "DU/1985/49"⟩, ⟨13, "DU/1991/179"⟩, ⟨13, "DU/1997/272"⟩, ⟨13, "DU/1997/770"⟩, ⟨13, "DU/1998/668"⟩, ⟨13, "DU/2000/1268"⟩, ⟨16, "DU/1994/591"⟩, ⟨16, "DU/1996/110"⟩, ⟨16, "DU/1997/661"⟩, ⟨16, "DU/1997/769"⟩, ⟨16, "DU/1997/1041"⟩, ⟨16, "DU/1998/668"⟩, ⟨16, "DU/1998/756"⟩, ⟨16, "DU/1998/1115"⟩, ⟨16, "DU/2000/136"⟩, ⟨16, "DU/2000/948"⟩, ⟨16, "DU/2000/1193"⟩, ⟨16, "DU/2000/1268"⟩, ⟨16, "DU/2001/45"⟩, ⟨16, "DU/2001/961"⟩, ⟨19, "DU/2000/1268"⟩, ⟨19, "DU/2001/636"⟩, ⟨22, "DU/1997/152"⟩, ⟨22, "DU/1997/554"⟩, ⟨22, "DU/1998/668"⟩, ⟨22, "DU/1998/1115"⟩, ⟨22, "DU/1999/636"⟩, ⟨22, "DU/1999/729"⟩, ⟨22, "DU/2000/136"⟩, ⟨22, "DU/2000/698"⟩, ⟨22, "DU/2000/1037"⟩, ⟨22, "DU/2000/1268"⟩, ⟨22, "DU/2001/969"⟩, ⟨23, "DU/1998/756"⟩, ⟨23, "DU/1998/887"⟩, ⟨23, "DU/1998/1116"⟩, ⟨23, "DU/1999/1255"⟩, ⟨23, "DU/2000/136"⟩, ⟨23, "DU/2000/1041"⟩, ⟨23, "DU/2001/64"⟩, ⟨23, "DU/2001/539"⟩, ⟨23, "DU/2001/961"⟩, ⟨29, "DU/1997/681"⟩, ⟨29, "DU/1998/756"⟩, ⟨32, "DU/2000/136"⟩, ⟨32, "DU/2000/718"⟩, ⟨32, "DU/2000/816"⟩, ⟨32, "DU/2000/1158"⟩, ⟨32, "DU/2000/1314"⟩, ⟨32, "DU/2001/18"⟩, ⟨32, "DU/2001/43"⟩, ⟨32, "DU/2001/761"⟩, ⟨32, "DU/2001/811"⟩, ⟨32, "DU/2001/1116"⟩, ⟨32, "DU/2001/1353"⟩, ⟨32, "DU/2001/1371"⟩, ⟨32, "DU/1997/943"⟩, ⟨72, "DU/1993/211"⟩, ⟨72, "DU/1996/496"⟩, ⟨72, "DU/1997/152"⟩, ⟨72, "DU/1997/272"⟩, ⟨72, "DU/1997/554"⟩, ⟨72, "DU/1997/770"⟩, ⟨72, "DU/1998/668"⟩, ⟨72, "DU/1999/778"⟩, ⟨72, "DU/2000/136"⟩, ⟨72, "DU/2000/1056"⟩, ⟨72, "DU/2000/1268"⟩, ⟨78, "DU/2001/1381"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨10, "DU/1991/452"⟩, ⟨10, "DU/1993/68"⟩, ⟨10, "DU/1997/369"⟩, ⟨10, "DU/2000/599"⟩, ⟨10, "DU/2001/1350"⟩, ⟨12, "DU/1998/575"⟩, ⟨12, "DU/2001/84"⟩, ⟨12, "DU/2001/473"⟩, ⟨12, "DU/2001/634"⟩, ⟨12, "DU/2001/1367"⟩, ⟨13, "DU/1991/452"⟩, ⟨16, "DU/1991/408"⟩, ⟨16, "DU/1992/315"⟩, ⟨16, "DU/1995/682"⟩, ⟨16, "DU/1999/255"⟩, ⟨16, "DU/1999/935"⟩, ⟨16, "DU/2000/28"⟩, ⟨16, "DU/2000/489"⟩, ⟨16, "DU/2001/1083"⟩, ⟨16, "DU/2001/1193"⟩, ⟨16, "DU/2001/1207"⟩, ⟨19, "DU/1993/249"⟩, ⟨22, "DU/2001/1207"⟩, ⟨23, "DU/1997/153"⟩, ⟨23, "DU/1997/468"⟩, ⟨23, "DU/1998/929"⟩, ⟨23, "DU/1999/439"⟩, ⟨23, "DU/1999/483"⟩, ⟨23, "DU/1999/700"⟩, ⟨23, "DU/1999/777"⟩, ⟨23, "DU/1999/802"⟩, ⟨23, "DU/1999/1236"⟩, ⟨23, "DU/2000/230"⟩, ⟨23, "DU/2000/1311"⟩, ⟨23, "DU/2001/1050"⟩, ⟨32, "DU/1999/928"⟩, ⟨32, "DU/2000/489"⟩, ⟨32, "DU/2000/550"⟩, ⟨32, "DU/2000/852"⟩, ⟨32, "DU/2001/475"⟩, ⟨32, "DU/2001/634"⟩, ⟨32, "DU/2001/954"⟩, ⟨32, "DU/2001/1207"⟩, ⟨32, "DU/2001/1229"⟩, ⟨72, "DU/1991/452"⟩, ⟨72, "DU/1993/68"⟩, ⟨72, "DU/1997/369"⟩, ⟨72, "DU/2000/599"⟩, ⟨72, "DU/2001/1350"⟩, ⟨79, "DU/2001/1380"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1382
