import PlLaw.Ext

/-! DU/2015/1994: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1994
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1991/408" => .uchylony
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2010/1131" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/53" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨22, "DU/2011/696"⟩, ⟨27, "DU/1998/887"⟩, ⟨34, "DU/2011/654"⟩, ⟨47, "DU/2011/654"⟩, ⟨54, "DU/2011/654"⟩, ⟨56, "DU/2009/417"⟩, ⟨61, "DU/2009/417"⟩, ⟨62, "DU/2009/417"⟩, ⟨63, "DU/2009/417"⟩, ⟨64, "DU/2009/417"⟩, ⟨105, "DU/1997/553"⟩, ⟨114, "DU/2018/1668"⟩, ⟨115, "DU/2018/1668"⟩, ⟨131, "DU/1999/636"⟩, ⟨146, "DU/2011/654"⟩, ⟨198, "DU/2019/53"⟩, ⟨206, "DU/2010/1131"⟩, ⟨211, "DU/2019/53"⟩, ⟨212, "DU/2023/1234"⟩, ⟨213, "DU/2023/1234"⟩, ⟨216, "DU/1960/168"⟩, ⟨218, "DU/2002/1270"⟩, ⟨234, "DU/2005/565"⟩, ⟨245, "DU/2011/657"⟩, ⟨252, "DU/2005/565"⟩, ⟨286, "DU/2011/657"⟩, ⟨407, "DU/1974/141"⟩, ⟨473, "DU/1960/168"⟩, ⟨532, "DU/1999/636"⟩, ⟨534, "DU/1974/141"⟩, ⟨617, "DU/1960/168"⟩, ⟨618, "DU/1960/168"⟩, ⟨619, "DU/1960/168"⟩, ⟨620, "DU/1983/173"⟩, ⟨633, "DU/1960/168"⟩, ⟨636, "DU/1960/168"⟩, ⟨643, "DU/1974/141"⟩, ⟨680, "DU/1974/141"⟩, ⟨716, "DU/2001/1198"⟩, ⟨728, "DU/1960/168"⟩, ⟨749, "DU/1983/173"⟩, ⟨861, "DU/1974/141"⟩, ⟨871, "DU/1964/296"⟩, ⟨878, "DU/1960/168"⟩, ⟨931, "DU/1966/151"⟩, ⟨1096, "DU/1997/555"⟩, ⟨1106, "DU/1997/555"⟩, ⟨1117, "DU/1997/555"⟩, ⟨1121, "DU/1997/555"⟩, ⟨1171, "DU/1997/555"⟩, ⟨1177, "DU/2001/1148"⟩, ⟨1228, "DU/2011/696"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨330, "DU/1991/408"⟩, ⟨563, "DU/1991/408"⟩, ⟨641, "DU/1991/408"⟩, ⟨1196, "DU/1991/408"⟩, ⟨1203, "DU/1991/408"⟩, ⟨1207, "DU/1991/408"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1994
