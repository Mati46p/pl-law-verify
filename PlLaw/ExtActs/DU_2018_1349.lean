import PlLaw.Ext

/-! DU/2018/1349: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1349
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/95" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/2000/985" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2011/112" => .obowiazujacy
  | "DU/2016/400" => .uchylony
  | "DU/2017/2186" => .uchylony
  | "DU/2017/850" => .obowiazujacy
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/130" => .obowiazujacy
  | "DU/2018/1302" => .uchylony
  | "DU/2018/538" => .obowiazujacy
  | "DU/2018/650" => .obowiazujacy
  | "DU/2018/651" => .obowiazujacy
  | "DU/2018/730" => .obowiazujacy
  | "DU/2018/754" => .uchylony
  | "DU/2018/994" => .uchylony
  | "DU/2018/995" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/1000"⟩, ⟨0, "DU/2011/112"⟩, ⟨10, "DU/2018/1000"⟩, ⟨10, "DU/1990/95"⟩, ⟨13, "DU/2018/1000"⟩, ⟨13, "DU/1998/578"⟩, ⟨14, "DU/2017/850"⟩, ⟨14, "DU/2000/985"⟩, ⟨15, "DU/2018/538"⟩, ⟨15, "DU/2018/650"⟩, ⟨15, "DU/2018/651"⟩, ⟨15, "DU/2018/730"⟩, ⟨15, "DU/2018/1000"⟩, ⟨15, "DU/2006/1592"⟩, ⟨16, "DU/2018/130"⟩, ⟨26, "DU/2002/1270"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/754"⟩, ⟨10, "DU/2018/994"⟩, ⟨13, "DU/2018/995"⟩, ⟨14, "DU/2016/400"⟩, ⟨15, "DU/2017/2186"⟩, ⟨26, "DU/2018/1302"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1349
