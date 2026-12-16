import PlLaw.Ext

/-! DU/1996/395: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1996_395
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1996/395" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2019/1168" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/111" => .uchylony
  | "DU/2020/1876" => .uchylony
  | "DU/2020/2369" => .obowiazujacy
  | "DU/2021/1162" => .obowiazujacy
  | "DU/2021/1285" => .uchylony
  | "DU/2021/1292" => .obowiazujacy
  | "DU/2021/1559" => .obowiazujacy
  | "DU/2021/1621" => .obowiazujacy
  | "DU/2021/291" => .uchylony
  | "DU/2021/353" => .obowiazujacy
  | "DU/2021/794" => .obowiazujacy
  | "DU/2021/803" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2021/794"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1996/395"⟩, ⟨1, "DU/2021/794"⟩, ⟨49, "DU/1960/168"⟩, ⟨69, "DU/2021/353"⟩, ⟨69, "DU/2021/794"⟩, ⟨69, "DU/2021/1621"⟩, ⟨69, "DU/1998/1118"⟩, ⟨89, "DU/2020/2369"⟩, ⟨89, "DU/2021/794"⟩, ⟨89, "DU/2021/803"⟩, ⟨89, "DU/2004/593"⟩, ⟨90, "DU/2004/593"⟩, ⟨91, "DU/2021/1162"⟩, ⟨91, "DU/2004/593"⟩, ⟨91, "DU/1998/1118"⟩, ⟨95, "DU/2021/1292"⟩, ⟨95, "DU/2021/1559"⟩, ⟨95, "DU/2004/2135"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/1168"⟩, ⟨69, "DU/2021/291"⟩, ⟨89, "DU/2020/1876"⟩, ⟨91, "DU/2020/111"⟩, ⟨95, "DU/2021/1285"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1996_395
