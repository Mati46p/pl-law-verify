import PlLaw.Ext

/-! DU/1997/779: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_779
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1971/114" => .obowiazujacy
  | "DU/1971/116" => .uchylony
  | "DU/1975/234" => .obowiazujacy
  | "DU/1975/91" => .uchylony
  | "DU/1981/124" => .uchylony
  | "DU/1982/125" => .obowiazujacy
  | "DU/1982/291" => .uchylony
  | "DU/1983/203" => .obowiazujacy
  | "DU/1983/35" => .uchylony
  | "DU/1984/275" => .uchylony
  | "DU/1985/100" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1986/193" => .obowiazujacy
  | "DU/1988/135" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1989/180" => .obowiazujacy
  | "DU/1990/121" => .obowiazujacy
  | "DU/1990/124" => .uchylony
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/251" => .obowiazujacy
  | "DU/1990/253" => .obowiazujacy
  | "DU/1990/297" => .uchylony
  | "DU/1990/422" => .obowiazujacy
  | "DU/1990/504" => .uchylony
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/332" => .uchylony
  | "DU/1991/408" => .uchylony
  | "DU/1991/422" => .uchylony
  | "DU/1991/450" => .uchylony
  | "DU/1991/461" => .obowiazujacy
  | "DU/1992/101" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/195" => .uchylony
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/396" => .obowiazujacy
  | "DU/1994/471" => .uchylony
  | "DU/1994/600" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/1995/163" => .uchylony
  | "DU/1995/17" => .uchylony
  | "DU/1995/475" => .obowiazujacy
  | "DU/1995/515" => .obowiazujacy
  | "DU/1995/601" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/2" => .uchylony
  | "DU/1996/269" => .obowiazujacy
  | "DU/1996/283" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/349" => .obowiazujacy
  | "DU/1997/369" => .uchylony
  | "DU/1997/43" => .obowiazujacy
  | "DU/1997/518" => .obowiazujacy
  | "DU/1997/539" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/589" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/643" => .uchylony
  | "DU/1997/661" => .obowiazujacy
  | "DU/1997/677" => .uchylony
  | "DU/1997/680" => .uchylony
  | "DU/1997/724" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨119, "DU/1991/234"⟩, ⟨119, "DU/1994/163"⟩, ⟨119, "DU/1996/110"⟩, ⟨119, "DU/1996/355"⟩, ⟨119, "DU/1996/723"⟩, ⟨119, "DU/1997/518"⟩, ⟨119, "DU/1997/554"⟩, ⟨119, "DU/1997/589"⟩, ⟨119, "DU/1997/769"⟩, ⟨122, "DU/1990/253"⟩, ⟨122, "DU/1997/43"⟩, ⟨125, "DU/1972/312"⟩, ⟨125, "DU/1975/234"⟩, ⟨125, "DU/1982/125"⟩, ⟨125, "DU/1983/203"⟩, ⟨125, "DU/1985/100"⟩, ⟨125, "DU/1986/193"⟩, ⟨125, "DU/1988/135"⟩, ⟨125, "DU/1989/180"⟩, ⟨125, "DU/1990/121"⟩, ⟨125, "DU/1990/251"⟩, ⟨125, "DU/1990/422"⟩, ⟨125, "DU/1991/131"⟩, ⟨125, "DU/1991/419"⟩, ⟨125, "DU/1992/101"⟩, ⟨125, "DU/1995/475"⟩, ⟨125, "DU/1997/272"⟩, ⟨128, "DU/1971/114"⟩, ⟨128, "DU/1982/125"⟩, ⟨128, "DU/1983/203"⟩, ⟨128, "DU/1985/60"⟩, ⟨128, "DU/1985/100"⟩, ⟨128, "DU/1986/193"⟩, ⟨128, "DU/1988/135"⟩, ⟨128, "DU/1989/180"⟩, ⟨128, "DU/1990/422"⟩, ⟨128, "DU/1992/101"⟩, ⟨128, "DU/1994/600"⟩, ⟨128, "DU/1995/29"⟩, ⟨128, "DU/1995/310"⟩, ⟨128, "DU/1997/349"⟩, ⟨128, "DU/1997/539"⟩, ⟨128, "DU/1997/602"⟩, ⟨128, "DU/1997/661"⟩, ⟨128, "DU/1997/724"⟩, ⟨131, "DU/1997/602"⟩, ⟨132, "DU/1990/179"⟩, ⟨132, "DU/1991/461"⟩, ⟨132, "DU/1992/254"⟩, ⟨132, "DU/1994/214"⟩, ⟨132, "DU/1995/515"⟩, ⟨132, "DU/1996/269"⟩, ⟨132, "DU/1996/496"⟩, ⟨132, "DU/1997/499"⟩, ⟨132, "DU/1997/554"⟩, ⟨140, "DU/1994/396"⟩, ⟨140, "DU/1995/601"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨119, "DU/1996/2"⟩, ⟨119, "DU/1996/283"⟩, ⟨122, "DU/1990/124"⟩, ⟨122, "DU/1991/450"⟩, ⟨122, "DU/1994/471"⟩, ⟨122, "DU/1997/153"⟩, ⟨125, "DU/1971/116"⟩, ⟨125, "DU/1975/91"⟩, ⟨125, "DU/1982/291"⟩, ⟨125, "DU/1983/35"⟩, ⟨125, "DU/1994/96"⟩, ⟨125, "DU/1997/643"⟩, ⟨128, "DU/1981/124"⟩, ⟨128, "DU/1983/35"⟩, ⟨128, "DU/1984/275"⟩, ⟨128, "DU/1988/324"⟩, ⟨128, "DU/1990/297"⟩, ⟨128, "DU/1990/504"⟩, ⟨128, "DU/1991/332"⟩, ⟨128, "DU/1991/408"⟩, ⟨128, "DU/1997/369"⟩, ⟨128, "DU/1997/677"⟩, ⟨132, "DU/1991/422"⟩, ⟨132, "DU/1995/17"⟩, ⟨132, "DU/1995/163"⟩, ⟨132, "DU/1997/153"⟩, ⟨132, "DU/1997/680"⟩, ⟨140, "DU/1994/195"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_779
