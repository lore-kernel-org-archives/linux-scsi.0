Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441460;
	b=ahlUcE0NcBp9nzBJmOweijH/beuSdreN7zmYyNmOWQgEUtMx118qyOQ0kTqAETo6nOz5
	 4YemtRB6Et8S2RiYYnGcecYgSD8MWmxspizu24irS2VML1P0SQZMYEb9IJCsgONOUObSG
	 tzQqJfD+v7uBC6ZABwPYG7LbBjjE4fWEELMjXlRl3z/eUNvMFrjW0vm9J4k7ePSsd7FJ7
	 yEO4MHlh6o+/7qeY8bnt7XuTlu7JQhR+sXYf7XxHLsq3Pqg7w5BCfmmbdC20Z0i35UKBc
	 N5vj+kPoAUxeipHws0Lr8nXkHtKrtRWWAH/Vuru4Z8qsntSxraiZm2nkjANyJKg9nlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441460;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=y1OQl30QjRCDtd2DxcdFZuf9EG6/pQR+XgDo3pLvPXE=;
	b=hIBaLUU9WlP386uPsULZvXdFvaGyAClA1Hl12WDGO0PWULZT03f+8b5Ho1hEV+m6p3xZ
	 HcJUfJ9/e3YftfBA6Ai/021W6Op+mBz3nQBJVbQY+RY+Q5LEGF1XndoRBB9K5DsEZ1MdA
	 9PmrdOD+YbBDefDuR5N11A+c0gesctYt0RJkgFbskCtzvv4EXFLeBEG63laQ3IRtK9+mU
	 rbpjXMcDpGYE74PxIkO/QG+PIpgMVLJMZTjRgbDwv4GWsVVcc7+Zen2cPKftrWLyA7unA
	 QyhF0ygeLjCAQ3BBIayXyjD+bJ0ezhFGNa9A6jRK2mx4zzRWddMNMbcvSHccobmXyqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ix95rwiP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PTarm3dd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43A71606A331
	for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 17:17:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43A71606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ix95rwiP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PTarm3dd
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFpDGm2019219
	for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 17:17:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	y1OQl30QjRCDtd2DxcdFZuf9EG6/pQR+XgDo3pLvPXE=; b=Ix95rwiPjDrCgpTh
	b5aowUQAgeOU7LJPToIc8MHNHtQsKXQbOys3i69yYqiAaQiumhPJ1GKQqAYDtw1o
	ukH2TNZO9S6eCE7RUVbg8fE3I8E5g+5z5m2kUeHnPzLyGHRMJhVNyAyqP0XQlXWG
	h3ZssFlmNZvz9BdFB/X0nQThpVt4lAp285NLViZR+GU/N5W76xa5Yg1GsmMUfjU5
	8fKuPfZNAg/eKdGgh0Quc465TfWb+Kt+wBARW0fGt1vynPB/Wtsr7/2ZAiSytcjN
	eXyMQqQM2POzQ46Ikzft44LLkMsbzaNyqJi1SBEYjCocX4bXOvRRBR9UoTba1mc2
	A1mjVQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse71k3k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 17:17:39 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b58410c467so2935911a91.1
        for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 09:17:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797441458; x=1798046258; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y1OQl30QjRCDtd2DxcdFZuf9EG6/pQR+XgDo3pLvPXE=;
        b=PTarm3dd7PFxksgZ9h227AZ6kEUdMEUnr/20GcR8QGKHt2tKMxeNtv2egl/wiYjUfe
         Sj+Wx1cYP5o5GzbeGhm2EAYZV0gqhxe4bwDIoG9IMLq8K5aW9L9VuSU3ynNEAFUz/Q2S
         6wtlMkpKjbt3Gjy7KEm9Mpt2OkOjQOXmlCtLZpduAC7LXxX4+7yMTqusTWVLcGQTYI+J
         tuDxjc6WYjGHv6QdY02djhv7XryL9viipmx78CPxEMUcQcoQW9ePvWBLrc/xZYH4INN1
         ecY30MHFaNbiguBu239clWq2xr0IbbDb/4076gyh7Mmc6WmuEWQ0ViFld+04MVMQOrGx
         91dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441458; x=1798046258;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y1OQl30QjRCDtd2DxcdFZuf9EG6/pQR+XgDo3pLvPXE=;
        b=P+Hj9VnvkCuUsx0sJTc61keV+EWD/QDmeUw5SSCneOsyIiMDd975iW4S8K8RsOvWg9
         NltZS6IzSYk2ezWTYzYIk6KJVg1nnSpMiSwtBDFbFC9wlGuhw0xx+BGvBs3miIfiomL/
         foCXB2QKgcoYbmSUIn62ayuGOqYnnKOuQwX8b9AKRTuBCalBikzFpxIluuI1aeeWQs9B
         93w+nObFYGNCuS+sK/00gw4ckeDe3l0mcKHJCzU2KQSXfqFoXs/Z3EeDsyIOC77cCGES
         LJ0r0zdXB2k9U3zuJU1xulzhxw7lIm531EEtzP1jEIVICRI9AddzY5F5mST4/9eb2GsF
         D0Tw==
X-Forwarded-Encrypted: i=1; AL+hErE0SMhBcAHokwXpP00YOPUmk6z8N4fYztVXAXLnQG4VhIJjbIyQzFD4XXRL4I0GpAEuLKUelB174vn5@vger.kernel.org
X-Gm-Message-State: AB4q+uGBqFIYJo+n/S8vxW6aYP2LovldWbRWRRQKOZBzgh9gO0xENxHd
	R8qdmDIG8m4QBTcCFXNbxG1r1IlrRLAyEjCCdO4Zgd0GAzpivm4YILl01VkgJMMa9wWOISIHLSc
	hLNgksVseBH8E6KeJ27PFiQDrSEussfDz86wuVzD8VwvZKM2Hm/SVWfNwi1c4rjv4
X-Gm-Gg: AZFdTZeJ6WNKdbp00hty9PTFqei9IUb6L/lWQTNEYgPQGdxNMV+shp/oSV3b4iJEdW8
	SS9S44wRSVUxO0deu2g6CZAvXbuDhx6wus6a5YNZsDkECk6Z0+N5Z4lyI9t1c84hEVHyOQsj7Nb
	FLDuFIUUhqhe4LPy9Usu2SkK0RymHh26DSqZUFO1k2CBZ0fhrqkMteGFMqsSM/toZUcwBuaj/4Y
	TjboAYZxFi52UnxaQ1c1OWyn25mCa0P0RDBEBYh/SMZMwCiTxA7hu5GfjSII5SbjCtdF6JgytDb
	0r8UIzsJgCXkq3+5iqMpq2q2hghlgbtxSeACeBcWcR8rVBkNGQWl6/JeTPUr8535Gw8PP7yYZH/
	bj5VbSmC/lAs6uBlbC7N1ShdCXsJJXoe2bMMCgz5LGEy2e18GJAo48QRGRgqEuNPy20n+ga1MEQ
	6t+TRxjv8o5Z/DgkLUrg==
X-Received: by 2002:a17:90b:3c84:b0:3b0:9a0d:b825 with SMTP id 98e67ed59e1d1-3b94ca261c2mr2780987a91.45.1797441457949;
        Wed, 16 Dec 2026 09:17:37 -0800 (PST)
X-Received: by 2002:a17:90b:3c84:b0:3b0:9a0d:b825 with SMTP id 98e67ed59e1d1-3b94ca261c2mr2779740a91.45.1797441425745;
        Wed, 16 Dec 2026 09:17:05 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351ee680sm11806311a91.9.2026.12.16.09.16.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:17:05 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 22:46:12 +0530
Subject: [PATCH v4 4/7] mmc: sdhci-msm: Unwind resources when ICE resume
 fails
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
Message-Id: <20261216-qcom_ice_pm_enable-v4-4-2c5ffbbcb1a0@oss.qualcomm.com>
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
        linux-mmc@vger.kernel.org, linux-scsi@vger.kernel.org,
        stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2OCBTYWx0ZWRfX6IWUlhCzQcgp
 dE7OyZhpY3LvJVh+9gcgDX845AFVxY6ZGNNyOLqapl4MTHs7fTJjCNnEfCt2lCQVVa1NzHURN9t
 u8IXJvyVaWCk+uXMlnyGpwqE4d+By/U=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2OCBTYWx0ZWRfXwK8XEIpID6K3
 3vj06Ngt5Q3EuJFW+okXPXAQ8un/xNJD6mw0IL808gWBY9M3FYRUoHAd6t9pTiheUjqyErtNbMn
 jRZL4IrnO5u+j9lPQLbtrVhbasfeA+ZlUQ5cCdIexSvL+bSSoR4b3zkZnFE1Ft+U5/IMzabTqxK
 tTPMmgzeHxIQa7o3l4N42OeLzO3W7FYuoePvatDNBack2Bccf44FUBO5b/B2uAZbEp6ZjlpaLrN
 7AN3oSu9MSOsU2MGhBiLt8LMGGfgf+sMi5RSGD124wg/IDAUehTIdNfGrh/adILd9NzkvoG3tFb
 bvuo+UFTI5dQSK4yvH3hzaRfRwGk73wLKyl/XL7SYWQcgk/cwUq5Ii0v6a2bk5neUOQwlrIufuk
 EKJgGcZYY9K7NcmlH5UISjiAdVEq9UCTlF/BqOpTv1pbUq5R+hXs0sh200Anm2KwuMpA9c3TQZ2
 7vgR4um9tFeF1BNxCug==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b22c7b3 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=YQgLZjDbzEmy5HfURNkA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: lGDEgiBuNukg7cGbkYvVNK298EFkUuiU
X-Proofpoint-GUID: lGDEgiBuNukg7cGbkYvVNK298EFkUuiU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160068

sdhci-msm runtime resume enables the bulk clocks and increase clocks
performance vote before resuming ICE. If ICE resume fails, the callback
returns with both resources held while the controller remains runtime
suspended.

Drop the performance vote and disable the bulk clocks on this error path
so that a failed resume does not retain clocks or performance votes.

Fixes: c93767cf64eb ("mmc: sdhci-msm: add Inline Crypto Engine support")
Cc: stable@vger.kernel.org
Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 drivers/mmc/host/sdhci-msm.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/mmc/host/sdhci-msm.c b/drivers/mmc/host/sdhci-msm.c
index d4957d41760b..2ad9212c6125 100644
--- a/drivers/mmc/host/sdhci-msm.c
+++ b/drivers/mmc/host/sdhci-msm.c
@@ -2978,19 +2978,26 @@ static int sdhci_msm_runtime_resume(struct device *dev)
 	if (msm_host->restore_dll_config && msm_host->clk_rate) {
 		ret = sdhci_msm_restore_sdr_dll_config(host);
 		if (ret)
-			return ret;
+			goto disable_clks;
 	}
 
 	dev_pm_opp_set_rate(dev, msm_host->clk_rate);
 
 	ret = sdhci_msm_ice_resume(msm_host);
 	if (ret)
-		return ret;
+		goto disable_opp;
 
 	spin_lock_irqsave(&host->lock, flags);
 	host->runtime_suspended = false;
 	spin_unlock_irqrestore(&host->lock, flags);
 
+	return 0;
+
+disable_opp:
+	dev_pm_opp_set_rate(dev, 0);
+disable_clks:
+	clk_bulk_disable_unprepare(ARRAY_SIZE(msm_host->bulk_clks),
+				   msm_host->bulk_clks);
 	return ret;
 }
 

-- 
2.34.1

