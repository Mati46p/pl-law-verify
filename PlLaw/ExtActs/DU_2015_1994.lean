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
  | "DU/2005/565" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2010/1131" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/53" => .obowiazujacy
  | "DU/2022/1733" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2026/26" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨22, "DU/2011/696"⟩, ⟨26, "DU/1998/887"⟩, ⟨33, "DU/2011/654"⟩, ⟨46, "DU/2011/654"⟩, ⟨53, "DU/2011/654"⟩, ⟨55, "DU/2009/417"⟩, ⟨60, "DU/2009/417"⟩, ⟨61, "DU/2009/417"⟩, ⟨62, "DU/2009/417"⟩, ⟨63, "DU/2009/417"⟩, ⟨104, "DU/1997/553"⟩, ⟨113, "DU/2018/1668"⟩, ⟨114, "DU/2018/1668"⟩, ⟨130, "DU/1999/636"⟩, ⟨145, "DU/2011/654"⟩, ⟨198, "DU/2019/53"⟩, ⟨206, "DU/2010/1131"⟩, ⟨211, "DU/2019/53"⟩, ⟨211, "DU/2023/1234"⟩, ⟨214, "DU/1960/168"⟩, ⟨232, "DU/2005/565"⟩, ⟨243, "DU/2011/657"⟩, ⟨250, "DU/2005/565"⟩, ⟨284, "DU/2011/657"⟩, ⟨405, "DU/1974/141"⟩, ⟨471, "DU/1960/168"⟩, ⟨530, "DU/1999/636"⟩, ⟨532, "DU/1974/141"⟩, ⟨615, "DU/1960/168"⟩, ⟨616, "DU/1960/168"⟩, ⟨617, "DU/1960/168"⟩, ⟨618, "DU/1983/173"⟩, ⟨631, "DU/1960/168"⟩, ⟨634, "DU/1960/168"⟩, ⟨641, "DU/1974/141"⟩, ⟨678, "DU/1974/141"⟩, ⟨714, "DU/2001/1198"⟩, ⟨726, "DU/1960/168"⟩, ⟨747, "DU/1983/173"⟩, ⟨863, "DU/1974/141"⟩, ⟨873, "DU/1964/296"⟩, ⟨880, "DU/1960/168"⟩, ⟨933, "DU/1966/151"⟩, ⟨1098, "DU/1997/555"⟩, ⟨1108, "DU/1997/555"⟩, ⟨1119, "DU/1997/555"⟩, ⟨1123, "DU/1997/555"⟩, ⟨1175, "DU/1997/555"⟩, ⟨1176, "DU/1997/553"⟩, ⟨1181, "DU/2001/1148"⟩, ⟨1232, "DU/2011/696"⟩, ⟨1234, "DU/2026/26"⟩, ⟨1236, "DU/2023/1234"⟩, ⟨1238, "DU/2011/654"⟩, ⟨1239, "DU/2022/1733"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨328, "DU/1991/408"⟩, ⟨1200, "DU/1991/408"⟩, ⟨1207, "DU/1991/408"⟩, ⟨1211, "DU/1991/408"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1994
