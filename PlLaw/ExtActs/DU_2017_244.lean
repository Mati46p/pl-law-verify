import PlLaw.Ext

/-! DU/2017/244: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_244
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2016/1137" => .uchylony
  | "DU/2016/1310" => .uchylony
  | "DU/2016/1483" => .uchylony
  | "DU/2016/1643" => .uchylony
  | "DU/2016/1749" => .uchylony
  | "DU/2016/1782" => .uchylony
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/1955" => .obowiazujacy
  | "DU/2016/2138" => .obowiazujacy
  | "DU/2016/2255" => .obowiazujacy
  | "DU/2016/2261" => .obowiazujacy
  | "DU/2017/60" => .obowiazujacy
  | "DU/2017/88" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/2138"⟩, ⟨0, "DU/1997/553"⟩, ⟨8, "DU/2016/1948"⟩, ⟨8, "DU/2016/1955"⟩, ⟨8, "DU/2017/60"⟩, ⟨8, "DU/1990/179"⟩, ⟨9, "DU/2016/1948"⟩, ⟨9, "DU/2016/1955"⟩, ⟨9, "DU/2017/60"⟩, ⟨9, "DU/1990/462"⟩, ⟨12, "DU/2016/1948"⟩, ⟨12, "DU/2016/2138"⟩, ⟨12, "DU/2016/2261"⟩, ⟨12, "DU/1997/555"⟩, ⟨15, "DU/2016/1948"⟩, ⟨15, "DU/2001/1353"⟩, ⟨16, "DU/2016/1948"⟩, ⟨16, "DU/2016/1955"⟩, ⟨16, "DU/2016/2255"⟩, ⟨16, "DU/2017/60"⟩, ⟨16, "DU/2006/708"⟩, ⟨17, "DU/2016/1947"⟩, ⟨17, "DU/2016/2255"⟩, ⟨17, "DU/2017/88"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/1137"⟩, ⟨8, "DU/2016/1782"⟩, ⟨9, "DU/2016/1643"⟩, ⟨12, "DU/2016/1749"⟩, ⟨15, "DU/2016/1483"⟩, ⟨16, "DU/2016/1310"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_244
