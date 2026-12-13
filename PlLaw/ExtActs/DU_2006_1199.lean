import PlLaw.Ext

/-! DU/2006/1199: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_1199
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1984/268" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1996/404" => .uchylony
  | "DU/1997/348" => .obowiazujacy
  | "DU/2000/1071" => .uchylony
  | "DU/2000/176" => .uchylony
  | "DU/2000/654" => .uchylony
  | "DU/2000/983" => .obowiazujacy
  | "DU/2001/25" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2003/1934" => .uchylony
  | "DU/2003/197" => .uchylony
  | "DU/2003/2273" => .obowiazujacy
  | "DU/2004/1160" => .obowiazujacy
  | "DU/2004/1694" => .obowiazujacy
  | "DU/2004/1807" => .uchylony
  | "DU/2004/1808" => .uchylony
  | "DU/2004/257" => .uchylony
  | "DU/2004/293" => .uchylony
  | "DU/2004/386" => .obowiazujacy
  | "DU/2004/623" => .obowiazujacy
  | "DU/2005/1110" => .obowiazujacy
  | "DU/2005/1201" => .uchylony
  | "DU/2005/1341" => .uchylony
  | "DU/2005/1462" => .obowiazujacy
  | "DU/2005/683" => .uchylony
  | "DU/2006/1200" => .obowiazujacy
  | "DU/2006/625" => .uchylony
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/902" => .uchylony
  | "DU/2006/969" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/2004/386"⟩, ⟨8, "DU/2005/1110"⟩, ⟨20, "DU/2006/1200"⟩, ⟨31, "DU/2006/1200"⟩, ⟨32, "DU/2006/1200"⟩, ⟨33, "DU/1984/268"⟩, ⟨33, "DU/1991/350"⟩, ⟨33, "DU/1992/86"⟩, ⟨40, "DU/2004/623"⟩, ⟨41, "DU/2006/708"⟩, ⟨41, "DU/2006/1123"⟩, ⟨41, "DU/1997/348"⟩, ⟨46, "DU/1984/268"⟩, ⟨47, "DU/2000/983"⟩, ⟨47, "DU/2003/2273"⟩, ⟨47, "DU/2004/1694"⟩, ⟨47, "DU/2005/1462"⟩, ⟨49, "DU/1960/168"⟩, ⟨189, "DU/2006/1200"⟩, ⟨195, "DU/2001/25"⟩, ⟨196, "DU/2006/1200"⟩, ⟨197, "DU/1997/348"⟩, ⟨243, "DU/2006/1200"⟩, ⟨281, "DU/2006/1200"⟩, ⟨310, "DU/2001/627"⟩, ⟨313, "DU/2004/623"⟩, ⟨332, "DU/2004/1160"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨8, "DU/2003/197"⟩, ⟨8, "DU/2005/1201"⟩, ⟨8, "DU/1996/404"⟩, ⟨33, "DU/2006/969"⟩, ⟨33, "DU/2000/176"⟩, ⟨33, "DU/2000/654"⟩, ⟨34, "DU/2004/1807"⟩, ⟨35, "DU/2004/1807"⟩, ⟨36, "DU/2004/1807"⟩, ⟨40, "DU/2004/257"⟩, ⟨40, "DU/2005/1341"⟩, ⟨41, "DU/2006/625"⟩, ⟨43, "DU/2004/1807"⟩, ⟨49, "DU/2000/1071"⟩, ⟨95, "DU/2004/1807"⟩, ⟨310, "DU/2006/902"⟩, ⟨313, "DU/2004/257"⟩, ⟨313, "DU/2005/1341"⟩, ⟨332, "DU/2003/1934"⟩, ⟨332, "DU/2004/293"⟩, ⟨332, "DU/2004/1808"⟩, ⟨332, "DU/2005/683"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_1199
