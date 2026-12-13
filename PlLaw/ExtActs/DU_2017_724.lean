import PlLaw.Ext

/-! DU/2017/724: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_724
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2002/1661" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1537" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2016/1289" => .uchylony
  | "DU/2016/1541" => .uchylony
  | "DU/2016/1636" => .uchylony
  | "DU/2016/1639" => .uchylony
  | "DU/2016/1896" => .uchylony
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/1988" => .uchylony
  | "DU/2016/1997" => .obowiazujacy
  | "DU/2016/2260" => .obowiazujacy
  | "DU/2016/719" => .uchylony
  | "DU/2016/831" => .obowiazujacy
  | "DU/2016/904" => .obowiazujacy
  | "DU/2017/196" => .uchylony
  | "DU/2017/452" => .obowiazujacy
  | "DU/2017/85" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/1948"⟩, ⟨0, "DU/2016/1997"⟩, ⟨0, "DU/2005/1538"⟩, ⟨63, "DU/2016/1948"⟩, ⟨63, "DU/2016/1997"⟩, ⟨63, "DU/2016/2260"⟩, ⟨63, "DU/2017/85"⟩, ⟨63, "DU/1997/939"⟩, ⟨64, "DU/2016/831"⟩, ⟨64, "DU/2016/904"⟩, ⟨64, "DU/2016/1948"⟩, ⟨64, "DU/2000/1099"⟩, ⟨65, "DU/2002/1661"⟩, ⟨66, "DU/2016/1948"⟩, ⟨66, "DU/2016/2260"⟩, ⟨66, "DU/2004/1546"⟩, ⟨69, "DU/2005/1537"⟩, ⟨91, "DU/2017/452"⟩, ⟨91, "DU/2005/1539"⟩, ⟨157, "DU/2006/1119"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/1636"⟩, ⟨63, "DU/2016/1988"⟩, ⟨64, "DU/2016/719"⟩, ⟨65, "DU/2016/1541"⟩, ⟨66, "DU/2016/1896"⟩, ⟨69, "DU/2016/1289"⟩, ⟨91, "DU/2016/1639"⟩, ⟨157, "DU/2017/196"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_724
