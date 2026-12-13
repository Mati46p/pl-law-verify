import PlLaw.Ext

/-! DU/1998/717: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1998_717
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1971/114" => .obowiazujacy
  | "DU/1971/116" => .uchylony
  | "DU/1971/118" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | "DU/1974/142" => .obowiazujacy
  | "DU/1975/234" => .obowiazujacy
  | "DU/1975/91" => .uchylony
  | "DU/1981/124" => .uchylony
  | "DU/1981/23" => .uchylony
  | "DU/1982/125" => .obowiazujacy
  | "DU/1982/291" => .uchylony
  | "DU/1983/163" => .obowiazujacy
  | "DU/1983/203" => .obowiazujacy
  | "DU/1983/35" => .uchylony
  | "DU/1984/275" => .uchylony
  | "DU/1985/100" => .obowiazujacy
  | "DU/1985/162" => .uchylony
  | "DU/1985/276" => .uchylony
  | "DU/1985/60" => .obowiazujacy
  | "DU/1986/193" => .obowiazujacy
  | "DU/1988/135" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1989/178" => .obowiazujacy
  | "DU/1989/180" => .obowiazujacy
  | "DU/1989/192" => .obowiazujacy
  | "DU/1990/121" => .obowiazujacy
  | "DU/1990/251" => .obowiazujacy
  | "DU/1990/297" => .uchylony
  | "DU/1990/422" => .obowiazujacy
  | "DU/1990/504" => .uchylony
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/258" => .uchylony
  | "DU/1991/332" => .uchylony
  | "DU/1991/408" => .uchylony
  | "DU/1992/101" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/547" => .obowiazujacy
  | "DU/1994/600" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/1995/475" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/335" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1996/647" => .uchylony
  | "DU/1996/686" => .obowiazujacy
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/349" => .obowiazujacy
  | "DU/1997/369" => .uchylony
  | "DU/1997/518" => .obowiazujacy
  | "DU/1997/539" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/643" => .uchylony
  | "DU/1997/661" => .obowiazujacy
  | "DU/1997/677" => .uchylony
  | "DU/1997/724" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/779" => .obowiazujacy
  | "DU/1997/884" => .obowiazujacy
  | "DU/1997/942" => .uchylony
  | "DU/1998/486" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/94" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1971/114"⟩, ⟨0, "DU/1982/125"⟩, ⟨0, "DU/1983/203"⟩, ⟨0, "DU/1985/60"⟩, ⟨0, "DU/1985/100"⟩, ⟨0, "DU/1986/193"⟩, ⟨0, "DU/1988/135"⟩, ⟨0, "DU/1989/180"⟩, ⟨0, "DU/1990/422"⟩, ⟨0, "DU/1992/101"⟩, ⟨0, "DU/1994/600"⟩, ⟨0, "DU/1995/29"⟩, ⟨0, "DU/1995/310"⟩, ⟨0, "DU/1995/475"⟩, ⟨0, "DU/1997/349"⟩, ⟨0, "DU/1997/539"⟩, ⟨0, "DU/1997/602"⟩, ⟨0, "DU/1997/661"⟩, ⟨0, "DU/1997/724"⟩, ⟨0, "DU/1997/779"⟩, ⟨0, "DU/1997/884"⟩, ⟨110, "DU/1972/312"⟩, ⟨110, "DU/1975/234"⟩, ⟨110, "DU/1982/125"⟩, ⟨110, "DU/1983/203"⟩, ⟨110, "DU/1985/100"⟩, ⟨110, "DU/1986/193"⟩, ⟨110, "DU/1988/135"⟩, ⟨110, "DU/1989/180"⟩, ⟨110, "DU/1990/121"⟩, ⟨110, "DU/1990/251"⟩, ⟨110, "DU/1990/422"⟩, ⟨110, "DU/1991/131"⟩, ⟨110, "DU/1991/419"⟩, ⟨110, "DU/1992/101"⟩, ⟨110, "DU/1995/475"⟩, ⟨110, "DU/1997/272"⟩, ⟨110, "DU/1997/779"⟩, ⟨202, "DU/1972/312"⟩, ⟨202, "DU/1974/142"⟩, ⟨202, "DU/1989/192"⟩, ⟨202, "DU/1990/251"⟩, ⟨202, "DU/1991/131"⟩, ⟨216, "DU/1998/668"⟩, ⟨216, "DU/1974/141"⟩, ⟨217, "DU/1989/178"⟩, ⟨217, "DU/1996/110"⟩, ⟨217, "DU/1996/496"⟩, ⟨221, "DU/1983/163"⟩, ⟨221, "DU/1996/110"⟩, ⟨222, "DU/1994/547"⟩, ⟨223, "DU/1996/561"⟩, ⟨223, "DU/1996/686"⟩, ⟨223, "DU/1997/518"⟩, ⟨223, "DU/1997/770"⟩, ⟨223, "DU/1998/486"⟩, ⟨223, "DU/1994/163"⟩, ⟨234, "DU/1971/114"⟩, ⟨240, "DU/1971/114"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1981/124"⟩, ⟨0, "DU/1983/35"⟩, ⟨0, "DU/1984/275"⟩, ⟨0, "DU/1988/324"⟩, ⟨0, "DU/1990/297"⟩, ⟨0, "DU/1990/504"⟩, ⟨0, "DU/1991/332"⟩, ⟨0, "DU/1991/408"⟩, ⟨0, "DU/1997/369"⟩, ⟨0, "DU/1997/677"⟩, ⟨0, "DU/1997/942"⟩, ⟨110, "DU/1971/116"⟩, ⟨110, "DU/1975/91"⟩, ⟨110, "DU/1982/291"⟩, ⟨110, "DU/1983/35"⟩, ⟨110, "DU/1994/96"⟩, ⟨110, "DU/1997/643"⟩, ⟨202, "DU/1971/118"⟩, ⟨202, "DU/1975/91"⟩, ⟨202, "DU/1982/291"⟩, ⟨202, "DU/1994/96"⟩, ⟨216, "DU/1998/94"⟩, ⟨217, "DU/1985/276"⟩, ⟨217, "DU/1981/23"⟩, ⟨221, "DU/1985/162"⟩, ⟨222, "DU/1991/258"⟩, ⟨223, "DU/1996/335"⟩, ⟨223, "DU/1996/647"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1998_717
