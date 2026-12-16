import PlLaw.Ext

/-! DU/2012/1068: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2012_1068
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1984/201" => .obowiazujacy
  | "DU/1984/318" => .obowiazujacy
  | "DU/1984/320" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2005/1016" => .obowiazujacy
  | "DU/2008/1173" => .obowiazujacy
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2012/1068" => .obowiazujacy
  | "DU/2013/1092" => .obowiazujacy
  | "DU/2017/142" => .obowiazujacy
  | "DU/2017/1523" => .uchylony
  | "DU/2018/1137" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/181" => .uchylony
  | "DU/2018/1866" => .obowiazujacy
  | "DU/2018/1915" => .uchylony
  | "DU/2018/2088" => .obowiazujacy
  | "DU/2018/2096" => .uchylony
  | "DU/2018/2243" => .obowiazujacy
  | "DU/2018/2245" => .obowiazujacy
  | "DU/2018/925" => .uchylony
  | "DU/2019/103" => .obowiazujacy
  | "DU/2019/1040" => .uchylony
  | "DU/2019/1043" => .obowiazujacy
  | "DU/2019/60" => .obowiazujacy
  | "DU/2019/730" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/2243"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2012/1068"⟩, ⟨1, "DU/2018/1669"⟩, ⟨2, "DU/2019/730"⟩, ⟨4, "DU/2018/1669"⟩, ⟨5, "DU/2019/730"⟩, ⟨29, "DU/1984/318"⟩, ⟨29, "DU/1984/319"⟩, ⟨29, "DU/1986/177"⟩, ⟨29, "DU/2005/1016"⟩, ⟨29, "DU/2017/142"⟩, ⟨29, "DU/1984/320"⟩, ⟨29, "DU/1984/321"⟩, ⟨29, "DU/2008/1173"⟩, ⟨29, "DU/2008/1174"⟩, ⟨30, "DU/2018/1137"⟩, ⟨30, "DU/2018/1669"⟩, ⟨30, "DU/2018/2245"⟩, ⟨30, "DU/2011/1368"⟩, ⟨47, "DU/2018/1668"⟩, ⟨58, "DU/1984/201"⟩, ⟨58, "DU/1984/202"⟩, ⟨58, "DU/1999/286"⟩, ⟨58, "DU/2013/1092"⟩, ⟨58, "DU/2013/1093"⟩, ⟨58, "DU/2018/1866"⟩, ⟨58, "DU/2018/2088"⟩, ⟨58, "DU/2019/103"⟩, ⟨62, "DU/2019/1043"⟩, ⟨62, "DU/1974/141"⟩, ⟨63, "DU/2019/1043"⟩, ⟨63, "DU/1982/214"⟩, ⟨65, "DU/1974/141"⟩, ⟨69, "DU/1974/141"⟩, ⟨70, "DU/1974/141"⟩, ⟨71, "DU/1974/141"⟩, ⟨131, "DU/2019/60"⟩, ⟨131, "DU/2019/730"⟩, ⟨131, "DU/2019/1133"⟩, ⟨131, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1523"⟩, ⟨0, "DU/2018/925"⟩, ⟨30, "DU/2018/181"⟩, ⟨62, "DU/2019/1040"⟩, ⟨63, "DU/2018/1915"⟩, ⟨131, "DU/2018/2096"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2012_1068
