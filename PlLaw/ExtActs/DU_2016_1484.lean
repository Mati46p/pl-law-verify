import PlLaw.Ext

/-! DU/2016/1484: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1484
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1537" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2013/1382" => .uchylony
  | "DU/2014/94" => .uchylony
  | "DU/2015/1260" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2016/1289" => .uchylony
  | "DU/2016/615" => .obowiazujacy
  | "DU/2016/719" => .uchylony
  | "DU/2016/831" => .obowiazujacy
  | "DU/2016/904" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/2016/831"⟩, ⟨1, "DU/2016/904"⟩, ⟨1, "DU/2000/1099"⟩, ⟨2, "DU/2004/1546"⟩, ⟨3, "DU/2005/1538"⟩, ⟨4, "DU/2015/978"⟩, ⟨4, "DU/2015/1260"⟩, ⟨4, "DU/2015/1844"⟩, ⟨4, "DU/2016/615"⟩, ⟨4, "DU/2016/996"⟩, ⟨4, "DU/2005/1539"⟩, ⟨5, "DU/2005/1537"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1, "DU/2016/719"⟩, ⟨3, "DU/2014/94"⟩, ⟨4, "DU/2013/1382"⟩, ⟨5, "DU/2016/1289"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1484
