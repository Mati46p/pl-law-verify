import PlLaw.Ext

/-! DU/2016/147: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_147
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1997/753" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/709" => .obowiazujacy
  | "DU/2009/1323" => .uchylony
  | "DU/2013/1422" => .uchylony
  | "DU/2014/1402" => .uchylony
  | "DU/2014/1411" => .uchylony
  | "DU/2014/243" => .uchylony
  | "DU/2014/253" => .uchylony
  | "DU/2015/1198" => .uchylony
  | "DU/2015/133" => .uchylony
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2015/1890" => .uchylony
  | "DU/2015/1929" => .uchylony
  | "DU/2015/2023" => .obowiazujacy
  | "DU/2015/355" => .uchylony
  | "DU/2015/553" => .uchylony
  | "DU/2015/990" => .uchylony
  | "DU/2016/96" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1990/179"⟩, ⟨16, "DU/1990/462"⟩, ⟨54, "DU/1997/753"⟩, ⟨55, "DU/2001/1070"⟩, ⟨59, "DU/2001/1353"⟩, ⟨72, "DU/2015/2023"⟩, ⟨72, "DU/2002/676"⟩, ⟨90, "DU/2015/1844"⟩, ⟨90, "DU/2002/1204"⟩, ⟨95, "DU/2006/709"⟩, ⟨114, "DU/2006/708"⟩, ⟨143, "DU/1990/179"⟩, ⟨143, "DU/2001/1353"⟩, ⟨144, "DU/1990/179"⟩, ⟨144, "DU/2001/1353"⟩, ⟨146, "DU/2002/676"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2015/355"⟩, ⟨16, "DU/2014/1402"⟩, ⟨30, "DU/2015/553"⟩, ⟨30, "DU/1991/442"⟩, ⟨54, "DU/2015/1198"⟩, ⟨54, "DU/2015/1890"⟩, ⟨55, "DU/2015/133"⟩, ⟨59, "DU/2016/96"⟩, ⟨72, "DU/2015/1929"⟩, ⟨90, "DU/2013/1422"⟩, ⟨91, "DU/2014/243"⟩, ⟨91, "DU/2004/1800"⟩, ⟨95, "DU/2014/253"⟩, ⟨114, "DU/2014/1411"⟩, ⟨132, "DU/2015/990"⟩, ⟨132, "DU/2009/1323"⟩, ⟨145, "DU/2004/1800"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_147
