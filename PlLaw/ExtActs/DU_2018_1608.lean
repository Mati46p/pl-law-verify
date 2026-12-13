import PlLaw.Ext

/-! DU/2018/1608: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1608
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/235" => .obowiazujacy
  | "DU/1991/236" => .obowiazujacy
  | "DU/1991/493" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/2002/556" => .obowiazujacy
  | "DU/2003/1608" => .obowiazujacy
  | "DU/2003/844" => .obowiazujacy
  | "DU/2004/1207" => .obowiazujacy
  | "DU/2005/551" => .obowiazujacy
  | "DU/2006/1077" => .obowiazujacy
  | "DU/2008/525" => .uchylony
  | "DU/2013/1291" => .obowiazujacy
  | "DU/2015/1240" => .obowiazujacy
  | "DU/2015/1881" => .uchylony
  | "DU/2015/2029" => .uchylony
  | "DU/2015/2142" => .uchylony
  | "DU/2016/1449" => .uchylony
  | "DU/2016/1474" => .uchylony
  | "DU/2016/7" => .uchylony
  | "DU/2017/2181" => .obowiazujacy
  | "DU/2017/2371" => .obowiazujacy
  | "DU/2017/842" => .uchylony
  | "DU/2017/862" => .uchylony
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/1076" => .obowiazujacy
  | "DU/2018/1247" => .uchylony
  | "DU/2018/1316" => .uchylony
  | "DU/2018/398" => .obowiazujacy
  | "DU/2018/399" => .uchylony
  | "DU/2018/594" => .uchylony
  | "DU/2018/650" => .obowiazujacy
  | "DU/2018/730" => .obowiazujacy
  | "DU/2018/917" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/234"⟩, ⟨47, "DU/2018/1000"⟩, ⟨47, "DU/2018/1076"⟩, ⟨47, "DU/1974/141"⟩, ⟨63, "DU/1991/235"⟩, ⟨72, "DU/2018/730"⟩, ⟨72, "DU/1991/236"⟩, ⟨73, "DU/2018/152"⟩, ⟨73, "DU/2018/1105"⟩, ⟨73, "DU/1991/493"⟩, ⟨74, "DU/1994/163"⟩, ⟨75, "DU/2002/556"⟩, ⟨76, "DU/2017/2181"⟩, ⟨76, "DU/2003/844"⟩, ⟨77, "DU/2003/1608"⟩, ⟨78, "DU/2018/1091"⟩, ⟨78, "DU/2004/1207"⟩, ⟨79, "DU/2018/398"⟩, ⟨79, "DU/2005/551"⟩, ⟨80, "DU/2018/398"⟩, ⟨80, "DU/2006/1077"⟩, ⟨82, "DU/2018/650"⟩, ⟨82, "DU/2013/1291"⟩, ⟨83, "DU/2015/1240"⟩, ⟨83, "DU/2017/2371"⟩, ⟨83, "DU/2018/1464"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2015/1881"⟩, ⟨47, "DU/2018/917"⟩, ⟨63, "DU/2015/2029"⟩, ⟨72, "DU/2018/399"⟩, ⟨73, "DU/2017/862"⟩, ⟨74, "DU/2018/1316"⟩, ⟨75, "DU/2018/1247"⟩, ⟨76, "DU/2016/1474"⟩, ⟨77, "DU/2018/594"⟩, ⟨78, "DU/2016/1449"⟩, ⟨79, "DU/2015/2142"⟩, ⟨80, "DU/2016/7"⟩, ⟨81, "DU/2008/525"⟩, ⟨82, "DU/2017/842"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1608
