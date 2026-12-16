import PlLaw.Ext

/-! DU/2017/1909: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_1909
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1989/92" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2014/1146" => .obowiazujacy
  | "DU/2018/2212" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2003/873"⟩, ⟨4, "DU/2009/1240"⟩, ⟨11, "DU/2003/873"⟩, ⟨34, "DU/1994/591"⟩, ⟨55, "DU/1994/591"⟩, ⟨62, "DU/2003/873"⟩, ⟨90, "DU/1974/141"⟩, ⟨106, "DU/2000/306"⟩, ⟨110, "DU/2001/1198"⟩, ⟨124, "DU/1964/93"⟩, ⟨147, "DU/2018/2212"⟩, ⟨147, "DU/1989/92"⟩, ⟨147, "DU/2003/873"⟩, ⟨165, "DU/2003/873"⟩, ⟨166, "DU/2014/1146"⟩, ⟨166, "DU/2009/1240"⟩, ⟨184, "DU/2003/873"⟩, ⟨185, "DU/2003/873"⟩, ⟨188, "DU/2003/873"⟩, ⟨212, "DU/2003/873"⟩, ⟨226, "DU/2009/1240"⟩, ⟨228, "DU/2009/1240"⟩, ⟨231, "DU/2009/1240"⟩, ⟨233, "DU/2009/1240"⟩, ⟨247, "DU/1994/591"⟩, ⟨248, "DU/2019/2019"⟩, ⟨259, "DU/2009/1240"⟩, ⟨268, "DU/1974/141"⟩, ⟨269, "DU/2008/1505"⟩, ⟨306, "DU/2025/531"⟩, ⟨308, "DU/2003/873"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_1909
