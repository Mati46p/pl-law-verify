import PlLaw.Ext

/-! DU/2002/110: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_110
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2002/110" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2018/2163" => .uchylony
  | "DU/2018/398" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/650" => .obowiazujacy
  | "DU/2019/1214" => .obowiazujacy
  | "DU/2019/1292" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/1590" => .obowiazujacy
  | "DU/2019/2294" => .obowiazujacy
  | "DU/2019/55" => .obowiazujacy
  | "DU/2019/700" => .uchylony
  | "DU/2019/730" => .obowiazujacy
  | "DU/2019/848" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2002/110"⟩, ⟨1, "DU/2018/398"⟩, ⟨1, "DU/2018/650"⟩, ⟨1, "DU/2019/55"⟩, ⟨1, "DU/2019/1214"⟩, ⟨2, "DU/2019/730"⟩, ⟨4, "DU/2018/398"⟩, ⟨4, "DU/2018/650"⟩, ⟨4, "DU/2019/55"⟩, ⟨4, "DU/2019/1214"⟩, ⟨5, "DU/2019/730"⟩, ⟨22, "DU/2019/1495"⟩, ⟨22, "DU/2018/646"⟩, ⟨50, "DU/1964/93"⟩, ⟨74, "DU/2019/730"⟩, ⟨74, "DU/2019/848"⟩, ⟨74, "DU/2019/1590"⟩, ⟨74, "DU/2019/2294"⟩, ⟨74, "DU/2005/565"⟩, ⟨84, "DU/2005/565"⟩, ⟨141, "DU/1964/93"⟩, ⟨167, "DU/2018/646"⟩, ⟨243, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/2163"⟩, ⟨22, "DU/2019/1292"⟩, ⟨74, "DU/2019/700"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_110
