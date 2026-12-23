import PlLaw.Ext

/-! DU/2011/1367: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_1367
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2002/1671" => .uchylony
  | "DU/2004/962" => .uchylony
  | "DU/2016/542" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1123" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨13, "DU/1997/602"⟩, ⟨28, "DU/2016/542"⟩, ⟨81, "DU/1960/168"⟩, ⟨84, "DU/1960/168"⟩, ⟨176, "DU/1997/602"⟩, ⟨182, "DU/1997/602"⟩, ⟨324, "DU/2018/646"⟩, ⟨507, "DU/2016/542"⟩, ⟨508, "DU/2016/542"⟩, ⟨509, "DU/2016/542"⟩, ⟨679, "DU/2016/542"⟩, ⟨680, "DU/2016/542"⟩, ⟨683, "DU/1960/168"⟩, ⟨683, "DU/2018/646"⟩, ⟨734, "DU/2018/646"⟩, ⟨784, "DU/2001/1371"⟩, ⟨833, "DU/1997/926"⟩, ⟨839, "DU/2019/1123"⟩, ⟨872, "DU/2001/43"⟩, ⟨879, "DU/2001/43"⟩, ⟨880, "DU/1997/602"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨875, "DU/2004/962"⟩, ⟨877, "DU/2002/1671"⟩, ⟨878, "DU/2004/962"⟩, ⟨882, "DU/2002/1671"⟩, ⟨883, "DU/2004/962"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_1367
