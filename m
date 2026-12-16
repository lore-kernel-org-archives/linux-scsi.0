Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441453;
	b=Y78ZJThCIinlaJDhb7bqKXUagQtgHfW5n2xrakFObWeoAj+CLo/efv7kAESB70zVP0WW
	 e8WEFLNiscgwhUBzQ1Im6YqhHM8whrMsAw5ee4Uf2jpfOccDblmklCbNTomBiTmgQ6ckg
	 M2uvYaa3lKoAd5b7oZy4Tma5iXUCnIeOj+cw3CMHybIAXnvHCSUKlloXGQJ+M9POAqcv/
	 rue+DRgIfr00cDc6ZZIYDph+77148rupT6hn61GcePgQllZAYSOM8qhvLVG9IWqFgZA/U
	 alxejFcOReSMvkqEh0vlO0xDhGKc5MMCsbPrHm5YJeXI0CnXUXVLdbXLYz1gnLNenmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441453;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=JdWumO3zGP5SR8U1y6EjSbkHEhxPq5X+MuxdUSI9GyE=;
	b=Y9hj/oobIIeLtN68Q+5A0y2CB8aooBRIUo1teEFBZBpUGTr+cRqCEGR29B6MKy6o5QMx
	 kJceqlPCUW2/NVg4rTNlgeKLK4Fx/pGkl2I97NtHG3+SF9If41ejqYBKFaAjF4eNf+m5f
	 6yARHuHuH/w55JxGzFrKTFbgjt5StQ+BECh6MfVLPboZuAH3Ll/xenx49tNsOOjEgrYx3
	 uz+/48UTVGZwYHc5TDVKpcbQlZQVIH0BHxq5YG0qSmf1PqtV7o0HoncEPsk7AxE96oNXv
	 26rVZ+71Fr8g5GnUN9x2m5GAgzxGGqHJtGI09HNY9buGC/DmU+e+wtZi/3yLMH2yL4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lkCMSbwd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GVuOtVy4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80429606A31D
	for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 17:17:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80429606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lkCMSbwd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GVuOtVy4
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFpLg4831867
	for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 17:17:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JdWumO3zGP5SR8U1y6EjSbkHEhxPq5X+MuxdUSI9GyE=; b=lkCMSbwdGxcBxyKE
	jbAp61XZo/ceSjVCgnxwmPxiAmLhyktdfhyz8COJEQjuIU5oiJIIq2mjttWym+3S
	GZg+2ErjfXh3PKkDu8D43wXpUPCTMRHtgxNbVwc5YFW9E/sIHuWjhSo5NqZhe+tz
	Vh+6Wf+aLNvo8gLUvZEe98BbfR7m0lWprPRlrQUiw32g7Nserq5OQWn4sQhCoQq+
	nAdfTuVjNOfKm3xmM5QsUFhLAjCwH0BudgWOy6+gkujiALFw4E8/yaUk+ybAsGtr
	Y8X0f08JFmz2n3l/SCmmWCwhPP7HV07fLdQf3q4hVQm69H+4kaPad0uMu434ge6j
	S+aI1A==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0hxdr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 17:17:31 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b456fee3b2so2414438a91.1
        for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 09:17:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797441451; x=1798046251; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JdWumO3zGP5SR8U1y6EjSbkHEhxPq5X+MuxdUSI9GyE=;
        b=GVuOtVy4D9JaRjr9bI8Xbn0gKXVHViHUS0cvObFVrRGSctTw9iWXUgtVlW1nsOnaAC
         6aYH1CWDykPXQOcuZ9AZF6V8FzHjtH/ntdHB14jH4eSJ6kHh5MtgcC4s/xVFfxpsoTjP
         pqi1q3sbTJgCYW6JNT6qkpK8cHubu/hZTNYhpwEDN5c1cHYAp3YLxe6KyhNFS4nbvexl
         A/GjcXmufUF90hgsBqzGZwvhLCfxqw34NHDhxshgmkL/49jAidR/1jLq1/yQG3DbfT4T
         a0UOZZwBdPMAGzUp0FjEuzrYCJpPQrrXoOl1+geQNNgehJ+eeONw066i5tSKXkbFUo3e
         Kxxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441451; x=1798046251;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JdWumO3zGP5SR8U1y6EjSbkHEhxPq5X+MuxdUSI9GyE=;
        b=OkYKxaq9ntiYZ/rx8IdGqMyf3spfi3ddg8wYuutrEtfL7rojiHaHysdbTsQmfWRlOc
         jQPmEeBNwI1VMHsqq79hnmSbquBJSXjvnnrVhaq8rFXMTPRlxq6xKACnaFm/UsT36rdH
         9FowSYv5+BXR4rGe9/+9uJxPKCV+U7WhY8waAEFTOWYP9fpdlCn+2gRMKcSF2UVDrEaH
         +TjccbwOPCDFv9I6EvfJSxpTCnl1DFabQOdm9ZbpbGGw8Eq9hKNSFpePe8zulliI9qNz
         Z1ErVLQGOWPxftM5XdxzqiCjdYjFYT/aHoX51DwaQukXTe5gNmUFfk2Phm/KmclIsXTp
         FYtQ==
X-Forwarded-Encrypted: i=1; AL+hErEvxTp2MwEuGD3jQyGIjmL0L5v8NcTu4JkdWg6ySWtWbAdbvRMXlYlO1bnyMMozfIoPECi5h82oii3A@vger.kernel.org
X-Gm-Message-State: AB4q+uGyQMWFvwqUJ4EuyUuaRVS+D5weaXNyfIT25+7hFuG7ETkhY9eY
	CvaKlJJ84zzDaieoCeiv+akUP6Wvuo+BjZ+G64CoNEiiiAlakXnRJ1ByBbjQrhZACHLnhWhiG1N
	EmxaLoshWUlH64IrYptCZmis7TMXrrHEqafMD66eHAvOoL8/FLxKW6vT7Z1b8q/T/q/WXzuAD
X-Gm-Gg: AZFdTZeaDuOYuBJcGQquOl9ggNBsmEulFzzrwh19zQY9RfDOZ5A0LVSabOTmOZxlioJ
	pfXO8GeKAfT0uMC0TXxk0jG1T5s18rCSvyH/NvnNi1k4ZI5tn3WIykpyBk9PZhHIbvRDXbRhxjN
	BhISHPSiMxuzxgzyqXPr+Dini8HWNnk658OhC46rZ90Sz6J3OcZYRkzFrqE9x9JnJXZGDgB5f9j
	j0+Ic8EdL2yK7jHhXgZEzdWZlYly04k6rlEbWh1EUfD8qHj7qoXahrFoPTjyIdDoY8vwf9/F2yq
	a4aAzEYtk1KnMdGZ9qwdXrEKt1HB5DZ4djmap5MyChTgWECoaYBxpE5Oi/fAw7ysRdUDR45m3dm
	TE0jwaRPOxC3+odB/Squ/cILYpqgB6ibQkua3iGtdmZ0dS6NnU6RoBAwQK5HVPm93qcimxUqoE5
	1wCXgGw2zCwalQ/3iyIg==
X-Received: by 2002:a17:90b:2681:b0:3b5:29e:11b0 with SMTP id 98e67ed59e1d1-3b945ee47fcmr2806927a91.17.1797441450497;
        Wed, 16 Dec 2026 09:17:30 -0800 (PST)
X-Received: by 2002:a17:90b:2681:b0:3b5:29e:11b0 with SMTP id 98e67ed59e1d1-3b945ee47fcmr2806901a91.17.1797441450001;
        Wed, 16 Dec 2026 09:17:30 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351ee680sm11806311a91.9.2026.12.16.09.17.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:17:29 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 22:46:14 +0530
Subject: [PATCH v4 6/7] soc: qcom: ice: Distinguish legacy and standalone
 ICE instances
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-qcom_ice_pm_enable-v4-6-2c5ffbbcb1a0@oss.qualcomm.com>
References: <20261216-qcom_ice_pm_enable-v4-0-2c5ffbbcb1a0@oss.qualcomm.com>
In-Reply-To: <20261216-qcom_ice_pm_enable-v4-0-2c5ffbbcb1a0@oss.qualcomm.com>
To: Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Harshal Dev <harshal.dev@oss.qualcomm.com>,
        Eric Biggers <ebiggers@google.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Satya Tangirala <satyat@google.com>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        Avri Altman <avri.altman@sandisk.com>,
        Anjana Hari <anjana.hari@oss.qualcomm.com>,
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>,
        Ram Kumar Dwivedi <ram.dwivedi@oss.qualcomm.com>
Cc: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-mmc@vger.kernel.org, linux-scsi@vger.kernel.org
X-Mailer: b4 0.15.2
X-Proofpoint-ORIG-GUID: psSDSkqqnSFlGTPB5ejiTuo1a-1X0ieK
X-Proofpoint-GUID: psSDSkqqnSFlGTPB5ejiTuo1a-1X0ieK
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b22c7ab cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=dvM3yqK1JUlnHtMH7MIA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2OCBTYWx0ZWRfX8PU28I3i71ZT
 t/GU4zAsL5nuC2GrC2GOHTvbiwRCS9VQXgbavMbvPNBb0NHEXlydWBI8vcdWdIJQ3pWu5w3dmWS
 +Ua9OWXopmCy2tTzA98GtBB+v+7lGMI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2OCBTYWx0ZWRfX1m/sKg+tH6/k
 TTJtgMD7gHsUg5gGf+eXCz5JhKZeHLlD7Pm6KE94y0pvTqwSAT+rswWMDny4vLAJ6vd8/0P62Af
 yucT3WqVG7M5T6Q5K2cdyiwpaaoWj69VWI9zeEHUdtyhyJKdTeUyp1KY4p5pmvkoVmEX2iXZOsQ
 7w8JJ+h+nNaPYnweHSwBMPJvSt4EA8OCeMZ6+3W0oBr23BCgBvHuDBpHAgBQt2K4sIvgJz2jESO
 BL8OYyKYRK4cK19dgocYWe+XhIWejpGbNmKwFwQn3HTN0e4mqNgE64vxj/JR3OT8cImo+JB0ash
 sypWBNPznLi2k+sZJtBUM9UOiFfn299AP6ODIGrxIqgqVeiVDAtwi24xzn1c3sGmrtFISEmtb/3
 yAfTnYwYDOLZu3BkdDpBXUJYvY4NHqHuScPFXPOleVDh/f31+IehyE1JGyCHOyoxEUHp9pAP71D
 DCeh5P54DG/vKa7IxsA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160068

Legacy ICE create an ICE instance using the storage device, while
standalone ICE implementation use a separately probed ICE device. Record
which path created each instance so that their PM ownership can be
handled separately.

This prepares the driver to distinguish PM ownership in the following
runtime PM change.

Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 drivers/soc/qcom/ice.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/soc/qcom/ice.c b/drivers/soc/qcom/ice.c
index d2e1dd88219c..b1c5bd4fb797 100644
--- a/drivers/soc/qcom/ice.c
+++ b/drivers/soc/qcom/ice.c
@@ -110,6 +110,7 @@ struct qcom_ice {
 
 	struct clk *core_clk;
 	struct clk *iface_clk;
+	bool legacy;
 	bool use_hwkm;
 	bool hwkm_init_complete;
 	u8 hwkm_version;
@@ -576,7 +577,8 @@ int qcom_ice_import_key(struct qcom_ice *ice,
 EXPORT_SYMBOL_GPL(qcom_ice_import_key);
 
 static struct qcom_ice *qcom_ice_create(struct device *dev,
-					void __iomem *base)
+					void __iomem *base,
+					bool legacy)
 {
 	struct qcom_ice *engine;
 
@@ -594,6 +596,7 @@ static struct qcom_ice *qcom_ice_create(struct device *dev,
 
 	engine->dev = dev;
 	engine->base = base;
+	engine->legacy = legacy;
 
 	/*
 	 * Legacy DT binding uses different clk names for each consumer,
@@ -660,7 +663,7 @@ static struct qcom_ice *of_qcom_ice_get(struct device *dev)
 			return ERR_CAST(base);
 
 		/* create ICE instance using consumer dev */
-		return qcom_ice_create(&pdev->dev, base);
+		return qcom_ice_create(&pdev->dev, base, true);
 	}
 
 	guard(mutex)(&ice_mutex);
@@ -764,7 +767,7 @@ static int qcom_ice_probe(struct platform_device *pdev)
 		return PTR_ERR(base);
 	}
 
-	engine = qcom_ice_create(&pdev->dev, base);
+	engine = qcom_ice_create(&pdev->dev, base, false);
 	if (IS_ERR(engine)) {
 		/* Store the error pointer for devm_of_qcom_ice_get() */
 		xa_store(&ice_handles, phandle, engine, GFP_KERNEL);

-- 
2.34.1

