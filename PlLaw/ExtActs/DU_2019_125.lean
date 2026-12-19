import PlLaw.Ext

/-! DU/2019/125: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_125
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1985/91" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/335" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1995/713" => .obowiazujacy
  | "DU/1996/491" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/753" => .obowiazujacy
  | "DU/1997/779" => .obowiazujacy
  | "DU/1997/883" => .uchylony
  | "DU/1999/930" => .obowiazujacy
  | "DU/2000/580" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/1269" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/709" => .obowiazujacy
  | "DU/2009/504" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2010/530" => .obowiazujacy
  | "DU/2011/1371" => .obowiazujacy
  | "DU/2014/24" => .obowiazujacy
  | "DU/2015/1688" => .obowiazujacy
  | "DU/2016/177" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/2072" => .obowiazujacy
  | "DU/2016/669" => .obowiazujacy
  | "DU/2016/904" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2017/648" => .obowiazujacy
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/5" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2018/729" => .obowiazujacy
  | "DU/2018/894" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | "DU/2022/1700" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2001/1070"⟩, ⟨3, "DU/1985/91"⟩, ⟨9, "DU/1990/179"⟩, ⟨14, "DU/2019/125"⟩, ⟨44, "DU/2019/125"⟩, ⟨52, "DU/2014/24"⟩, ⟨53, "DU/2016/904"⟩, ⟨62, "DU/2019/125"⟩, ⟨89, "DU/2019/125"⟩, ⟨119, "DU/1990/462"⟩, ⟨126, "DU/2019/125"⟩, ⟨147, "DU/1991/131"⟩, ⟨147, "DU/2019/125"⟩, ⟨148, "DU/1991/335"⟩, ⟨149, "DU/1991/444"⟩, ⟨150, "DU/1995/713"⟩, ⟨151, "DU/1996/491"⟩, ⟨152, "DU/1997/348"⟩, ⟨153, "DU/1997/557"⟩, ⟨157, "DU/1997/753"⟩, ⟨162, "DU/2001/1070"⟩, ⟨163, "DU/1997/779"⟩, ⟨163, "DU/2019/125"⟩, ⟨164, "DU/2001/43"⟩, ⟨165, "DU/2001/1189"⟩, ⟨183, "DU/2001/1070"⟩, ⟨189, "DU/2001/1353"⟩, ⟨192, "DU/2001/1371"⟩, ⟨195, "DU/2002/676"⟩, ⟨195, "DU/2019/125"⟩, ⟨196, "DU/2002/1269"⟩, ⟨200, "DU/2001/1070"⟩, ⟨201, "DU/2003/789"⟩, ⟨202, "DU/2003/1152"⟩, ⟨203, "DU/2006/708"⟩, ⟨204, "DU/2006/709"⟩, ⟨204, "DU/2019/125"⟩, ⟨227, "DU/2009/504"⟩, ⟨251, "DU/2010/523"⟩, ⟨308, "DU/1983/173"⟩, ⟨364, "DU/2011/1371"⟩, ⟨366, "DU/2000/580"⟩, ⟨372, "DU/2010/530"⟩, ⟨372, "DU/1990/179"⟩, ⟨373, "DU/2010/1228"⟩, ⟨374, "DU/2011/1371"⟩, ⟨474, "DU/2015/1688"⟩, ⟨474, "DU/2019/125"⟩, ⟨475, "DU/2016/177"⟩, ⟨476, "DU/2016/669"⟩, ⟨477, "DU/2016/1947"⟩, ⟨482, "DU/2019/125"⟩, ⟨483, "DU/2019/125"⟩, ⟨486, "DU/2016/2072"⟩, ⟨489, "DU/2001/1070"⟩, ⟨490, "DU/2017/648"⟩, ⟨490, "DU/2019/125"⟩, ⟨491, "DU/2017/1566"⟩, ⟨492, "DU/2018/5"⟩, ⟨496, "DU/2018/138"⟩, ⟨511, "DU/2018/729"⟩, ⟨522, "DU/2018/723"⟩, ⟨528, "DU/2018/894"⟩, ⟨537, "DU/2022/1700"⟩, ⟨537, "DU/2019/125"⟩, ⟨551, "DU/1997/557"⟩, ⟨551, "DU/1997/555"⟩, ⟨551, "DU/1999/930"⟩, ⟨551, "DU/2001/1148"⟩, ⟨551, "DU/2014/24"⟩, ⟨551, "DU/2016/177"⟩, ⟨551, "DU/2022/1700"⟩, ⟨587, "DU/2018/1000"⟩, ⟨609, "DU/1960/168"⟩, ⟨695, "DU/2022/1700"⟩, ⟨706, "DU/2002/1204"⟩, ⟨944, "DU/1960/168"⟩, ⟨946, "DU/1960/168"⟩, ⟨951, "DU/2002/1270"⟩, ⟨957, "DU/2018/1000"⟩, ⟨959, "DU/1964/296"⟩, ⟨965, "DU/2018/1000"⟩, ⟨967, "DU/2018/1000"⟩, ⟨981, "DU/2010/523"⟩, ⟨1009, "DU/2018/1000"⟩, ⟨1012, "DU/2022/1700"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨14, "DU/1997/883"⟩, ⟨44, "DU/1997/883"⟩, ⟨126, "DU/1997/883"⟩, ⟨969, "DU/1997/883"⟩, ⟨974, "DU/1997/883"⟩, ⟨977, "DU/1997/883"⟩, ⟨1009, "DU/1997/883"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_125
