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
def okRefs : List ExtRef := [⟨2, "DU/2003/873"⟩, ⟨4, "DU/2009/1240"⟩, ⟨10, "DU/2003/873"⟩, ⟨33, "DU/1994/591"⟩, ⟨54, "DU/1994/591"⟩, ⟨61, "DU/2003/873"⟩, ⟨89, "DU/1974/141"⟩, ⟨105, "DU/2000/306"⟩, ⟨109, "DU/2001/1198"⟩, ⟨123, "DU/1964/93"⟩, ⟨146, "DU/2018/2212"⟩, ⟨146, "DU/1989/92"⟩, ⟨146, "DU/2003/873"⟩, ⟨165, "DU/2003/873"⟩, ⟨166, "DU/2014/1146"⟩, ⟨166, "DU/2009/1240"⟩, ⟨184, "DU/2003/873"⟩, ⟨185, "DU/2003/873"⟩, ⟨188, "DU/2003/873"⟩, ⟨212, "DU/2003/873"⟩, ⟨226, "DU/2009/1240"⟩, ⟨228, "DU/2009/1240"⟩, ⟨231, "DU/2009/1240"⟩, ⟨233, "DU/2009/1240"⟩, ⟨247, "DU/1994/591"⟩, ⟨248, "DU/2019/2019"⟩, ⟨264, "DU/2009/1240"⟩, ⟨273, "DU/1974/141"⟩, ⟨274, "DU/2008/1505"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_1909
