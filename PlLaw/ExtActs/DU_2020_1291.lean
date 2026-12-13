import PlLaw.Ext

/-! DU/2020/1291: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_1291
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1950/336" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2009/1708" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2018/2150" => .uchylony
  | "DU/2019/1387" => .uchylony
  | "DU/2019/965" => .uchylony
  | "DU/2020/266" => .uchylony
  | "DU/2020/295" => .uchylony
  | "DU/2020/321" => .obowiazujacy
  | "DU/2020/514" => .uchylony
  | "DU/2020/567" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2020/695" => .obowiazujacy
  | "DU/2020/702" => .uchylony
  | "DU/2020/875" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2020/567"⟩, ⟨0, "DU/1997/152"⟩, ⟨221, "DU/1950/336"⟩, ⟨231, "DU/1991/350"⟩, ⟨232, "DU/2020/321"⟩, ⟨232, "DU/2020/568"⟩, ⟨232, "DU/2020/695"⟩, ⟨232, "DU/2020/875"⟩, ⟨232, "DU/1998/887"⟩, ⟨233, "DU/2009/1708"⟩, ⟨268, "DU/2020/567"⟩, ⟨268, "DU/2011/654"⟩, ⟨284, "DU/2011/654"⟩, ⟨313, "DU/2011/657"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/514"⟩, ⟨221, "DU/2018/2150"⟩, ⟨231, "DU/2019/1387"⟩, ⟨232, "DU/2020/266"⟩, ⟨233, "DU/2019/965"⟩, ⟨268, "DU/2020/295"⟩, ⟨313, "DU/2020/702"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_1291
