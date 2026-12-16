import PlLaw.Ext

/-! DU/2020/2401: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_2401
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/179" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/2001/1083" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2007/589" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2009/1708" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | "DU/2015/1994" => .obowiazujacy
  | "DU/2017/1473" => .obowiazujacy
  | "DU/2018/1115" => .obowiazujacy
  | "DU/2018/1532" => .obowiazujacy
  | "DU/2019/399" => .obowiazujacy
  | "DU/2020/1291" => .obowiazujacy
  | "DU/2020/1493" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/179"⟩, ⟨1, "DU/1997/152"⟩, ⟨24, "DU/2004/2135"⟩, ⟨35, "DU/2006/1410"⟩, ⟨48, "DU/1974/141"⟩, ⟨50, "DU/1974/141"⟩, ⟨57, "DU/2008/1570"⟩, ⟨63, "DU/2009/1708"⟩, ⟨68, "DU/2011/654"⟩, ⟨75, "DU/2011/657"⟩, ⟨77, "DU/2009/417"⟩, ⟨83, "DU/2011/696"⟩, ⟨84, "DU/2011/657"⟩, ⟨97, "DU/2011/1039"⟩, ⟨102, "DU/2015/1994"⟩, ⟨103, "DU/2017/1473"⟩, ⟨106, "DU/2018/1115"⟩, ⟨120, "DU/2018/1532"⟩, ⟨123, "DU/2019/399"⟩, ⟨128, "DU/2020/374"⟩, ⟨131, "DU/2020/1291"⟩, ⟨135, "DU/2004/2135"⟩, ⟨136, "DU/2011/1039"⟩, ⟨137, "DU/2011/1039"⟩, ⟨140, "DU/2018/1532"⟩, ⟨140, "DU/2020/374"⟩, ⟨140, "DU/2020/1493"⟩, ⟨144, "DU/2007/589"⟩, ⟨163, "DU/1991/179"⟩, ⟨163, "DU/2006/1410"⟩, ⟨163, "DU/2011/654"⟩, ⟨163, "DU/2011/1039"⟩, ⟨163, "DU/2018/1115"⟩, ⟨163, "DU/2019/399"⟩, ⟨163, "DU/2020/1291"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨23, "DU/2001/1083"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_2401
