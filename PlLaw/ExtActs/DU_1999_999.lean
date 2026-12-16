import PlLaw.Ext

/-! DU/1999/999: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1999_999
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1997/469" => .uchylony
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2010/620" => .obowiazujacy
  | "DU/2017/1530" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2025/622" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨44, "DU/1964/93"⟩, ⟨45, "DU/2002/1204"⟩, ⟨45, "DU/1964/93"⟩, ⟨57, "DU/2019/2019"⟩, ⟨57, "DU/2022/1079"⟩, ⟨67, "DU/2017/59"⟩, ⟨68, "DU/2017/59"⟩, ⟨70, "DU/1991/425"⟩, ⟨83, "DU/2017/1530"⟩, ⟨93, "DU/1991/425"⟩, ⟨206, "DU/2018/1668"⟩, ⟨208, "DU/1974/141"⟩, ⟨267, "DU/2025/1564"⟩, ⟨269, "DU/2025/622"⟩, ⟨273, "DU/2010/620"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨251, "DU/1997/469"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1999_999
