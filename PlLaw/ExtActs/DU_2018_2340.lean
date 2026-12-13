import PlLaw.Ext

/-! DU/2018/2340: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_2340
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2009/206" => .obowiazujacy
  | "DU/2011/168" => .obowiazujacy
  | "DU/2015/222" => .obowiazujacy
  | "DU/2017/2234" => .uchylony
  | "DU/2018/1614" => .uchylony
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/2244" => .obowiazujacy
  | "DU/2018/2245" => .obowiazujacy
  | "DU/2018/262" => .uchylony
  | "DU/2018/514" => .uchylony
  | "DU/2018/650" => .obowiazujacy
  | "DU/2018/762" => .uchylony
  | "DU/2018/917" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/650"⟩, ⟨0, "DU/2018/2245"⟩, ⟨0, "DU/2015/222"⟩, ⟨60, "DU/1997/943"⟩, ⟨61, "DU/2018/2244"⟩, ⟨61, "DU/2004/880"⟩, ⟨62, "DU/2018/1629"⟩, ⟨62, "DU/2018/1669"⟩, ⟨62, "DU/2011/168"⟩, ⟨72, "DU/2009/206"⟩, ⟨107, "DU/1974/141"⟩, ⟨110, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/514"⟩, ⟨60, "DU/2018/762"⟩, ⟨61, "DU/2018/1614"⟩, ⟨62, "DU/2018/262"⟩, ⟨72, "DU/2017/2234"⟩, ⟨107, "DU/2018/917"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_2340
