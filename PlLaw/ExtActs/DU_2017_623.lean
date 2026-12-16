import PlLaw.Ext

/-! DU/2017/623: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_623
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/353" => .obowiazujacy
  | "DU/2004/76" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1199" => .obowiazujacy
  | "DU/2006/1539" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2017/624" => .obowiazujacy
  | "DU/2022/24" => .obowiazujacy
  | "DU/2022/2727" => .obowiazujacy
  | "DU/2023/1130" => .obowiazujacy
  | "DU/2024/1964" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2009/1240"⟩, ⟨11, "DU/1991/464"⟩, ⟨42, "DU/1974/141"⟩, ⟨46, "DU/2001/1198"⟩, ⟨50, "DU/1964/93"⟩, ⟨59, "DU/1964/93"⟩, ⟨64, "DU/2008/1505"⟩, ⟨66, "DU/2008/1505"⟩, ⟨70, "DU/1960/168"⟩, ⟨93, "DU/2006/1199"⟩, ⟨105, "DU/2022/24"⟩, ⟨106, "DU/2022/24"⟩, ⟨109, "DU/2001/353"⟩, ⟨110, "DU/2006/1539"⟩, ⟨110, "DU/2023/1130"⟩, ⟨113, "DU/1995/439"⟩, ⟨135, "DU/1991/464"⟩, ⟨163, "DU/2004/76"⟩, ⟨163, "DU/2022/2727"⟩, ⟨164, "DU/2004/76"⟩, ⟨164, "DU/2022/2727"⟩, ⟨168, "DU/2005/565"⟩, ⟨170, "DU/2009/1240"⟩, ⟨178, "DU/1964/93"⟩, ⟨180, "DU/2005/1539"⟩, ⟨211, "DU/2017/624"⟩, ⟨212, "DU/2024/1964"⟩, ⟨213, "DU/2017/624"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_623
