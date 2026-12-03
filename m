Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300573;
	b=DQmfxVsnh1wMkXJD3p4c6fwelTNG8sjJ/3vXuNgd94mcyxxKv3hKcgNsy0natXrtrmaj
	 j5z/0VzArhb0vOT3GofnPZlvtD+NY9s/yfhHrX8kJIygJaWer13Cm2YyizqqZOig9jy08
	 qetAHRL15hmQSibiWIs0ejJOkZH28DjRpNPozR0W0OPtbkABT/3VhZb76wl9CeOiLtAwz
	 sybCnJPhAsdByIuWFI3ROi2+D0mI2YtermysrWgrDUz+MqDgdHJnxyD5dbeCXPCUZAPek
	 JRgI32N8WhS+ST9Lsbs52ACfEM87uRZlHlndTcF8IXCi2IlW/rdTyjpvgoq2v/4rCgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300573;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=I8AGtvGNpbewV3tdd2meuCtKHza0lXnNWH2fNv4kYvo=;
	b=eRQs4tOJ4cKdLc9xqJkEN5oz0m0roClEh7VZsvI1OS14UChW0C/ydQy3QFL5Y/10Vy9M
	 q6s3UUDalfJQU5zl6z5lKhRnTXf+drhgjEr9wq9n+feDPFpO8tHJYgD5YhCFaEIYJHt5M
	 ru0s3ogOu6ccsBvOnTxJPSli1wvQQNbEXwpy2dz4ayeCg+YIeI48D3+HGv4BarzWV2FMc
	 CB2rK/+NA7nygBHys8Xz1QWaxZ2ammhRl9Z99aHa8hV48GKEJR/CV+MpJuvAIsyhkIhN5
	 G5i/Mdy+fBAeYSVDOaFaaHpWovjtay2fg2uL1+8uogE0rWg21dkr3EvmZCsHLER8WRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q54bgsZ7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jWjmFng1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A419606A322
	for <linux-scsi@vger.kernel.org>; Thu,  3 Dec 2026 12:22:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A419606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q54bgsZ7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jWjmFng1
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3BBB1i1809618
	for <linux-scsi@vger.kernel.org>; Thu, 3 Dec 2026 12:22:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	I8AGtvGNpbewV3tdd2meuCtKHza0lXnNWH2fNv4kYvo=; b=Q54bgsZ7davPWWkD
	d2xLswtMKik3ACmJX0tNJQC5Jr93WsK3sN/dmRuOyAaIji68/QMF9FEKYwiOfeeg
	RkXv0cBea++Cr3S4YKNPMjPTRPPasO2eSmvW12sUoCw2AezWLZbie5gkBd2Cdj57
	MqwcrmJIybA91C4iWJMhu49oKMipkl05Vs2UtXpt+zwFHqlntrKXz1RRxMCL7UlW
	uzmT/QfBurBFdwgXxkgWiLRgiovImobJ0TvBtJlLNF8ZxmiFbs5UqL98tSOMDO+b
	89i/3u2Srx72rNsEkmhlc1znCvaltIbDP8ZKLTAXDFHdmhHXuASUJYniun3F3GG9
	ow8Wig==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6durhsu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-scsi@vger.kernel.org>; Thu, 03 Dec 2026 12:22:52 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b58410c467so5293887a91.1
        for <linux-scsi@vger.kernel.org>; Thu, 03 Dec 2026 04:22:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796300571; x=1796905371; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I8AGtvGNpbewV3tdd2meuCtKHza0lXnNWH2fNv4kYvo=;
        b=jWjmFng1c4coSE5vK2WUfXWrTFKSZpmfUHLBG6Teb7jG6jriXHIXC3y3TXFAAXV/v3
         Zjd3EwNkapjr55a5TRyCT3Yx+jsT7aprqUINwIZPCO1jZkvmNpnyoHVBqzRY346Pov6i
         Tg5fWePpQjDTY4gvsP5Km04wCN8ulDUto7We19T6hDJh/FG4OIEQOfBRT9XBM7jF2W0p
         ZG2MszYRWQtXsTD0Awi4KGQRyx1DAmpLaY9S4v+NbQ0cPzmQ4pVfRYnM+JHd5Y3V0Z/d
         vpvTyI6xqgGZ0BhGu7GrZXm2Hl8uhbURjukEUbmmXiRvjKbl7LTXoR6rar7muQD6CW/r
         X3BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300571; x=1796905371;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I8AGtvGNpbewV3tdd2meuCtKHza0lXnNWH2fNv4kYvo=;
        b=hMG0Zhd+iu5HMwPmgdntGto8Wll/fFszqCsIYvAEFN/9lkU1q+JvpIBDPoz2ow3SqS
         h5zZfuKGt1FMHIBrFgPLjK9qQ3wJGB4shnjq729BNUSyxVjkkohjukBvARkcFI8Bzk6Z
         X2ccSbl5gsKJjMyB2xIGBIcXqZ476ZmyS7TgK++0Re+rx/W25NeWjlQfOGloXVe79lCO
         lV2i3oHWxHKF0HIIJKBeN1khvD0woA8TUaOSMA8A+ntJ/bBV27RtOX1SSGtBbP+N3HYp
         +wtphe3qFgboaLWjvgJgXQfnTudK9ZKaz5Ohb8xTp9R4rFBAw2+EGzOTaz1ziVB5tnPI
         RpeA==
X-Forwarded-Encrypted: i=1; AL+hErESVGbPVwPEwDwtvO/lmxreeIyl+laA7cqi3I1W92rtvx8R25yAd2nUIQlkXAazgaDNy5kjUc2hvbSM@vger.kernel.org
X-Gm-Message-State: APuU4Z91EQ0MUkLrQcjBj9M+1xDF9AmM1qCyEZ1LT3L7JBLKZVyJ0u1x
	uwkpv/YSmydmilmjrnn9YiBHZxaPtng7ORTKK9tM6yfofFqgWRC/mJ1BfNMrm1UkxY0nNES5PFH
	ykGKfQhxrxkOa2221IR01vXhSd5GVWKAKE86fXMpnTamGsHvn5wE48Atqhw3QPtro
X-Gm-Gg: AZFdTZfzyJObdKT15EFdAYtPjdMTX6PP9baLx6tpWwCVmYwJGHnhjItzI2MDscKceHw
	bOikBUDBtfxvoSqHTMY/1N0hH/fgdLf5LvLLH1P+x3fLHSxPas9PblffoLjXVa94xIW24S7IjYm
	UqAERExLStzJc6iX7XfFwKxewVC6v5PJZHviMQ4cOQZPTcy0ylRnviEmD4NOSCicatm/mNAq/qx
	yWt+cvCu8qiBMHXR3RQ5btRYNC/fw2RnNu9NWov+hWigs/Ky2FxJekMYQ9Gwlx1f+lod6zWTXVM
	C6j2/DlRhkXcvOJESGGCEAM9H0ekdO09ysiZUuTNizNlDOCtdrGGdDpNjQeHIW5Zajt3Q+ajuls
	EaqkUCAdmmKdK49VGT+YgD+qiOMuY+9w10OZOnZSdmkpPqstJsMLb7MFanf/wuHXse0hPC7WsFO
	7gjNfrew==
X-Received: by 2002:a17:90b:4d10:b0:3b3:c4dd:5437 with SMTP id 98e67ed59e1d1-3b41c852d1dmr45560109a91.5.1796300571025;
        Thu, 03 Dec 2026 04:22:51 -0800 (PST)
X-Received: by 2002:a17:90b:4d10:b0:3b3:c4dd:5437 with SMTP id 98e67ed59e1d1-3b41c852d1dmr45560090a91.5.1796300570546;
        Thu, 03 Dec 2026 04:22:50 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c764a033sm4320952a91.1.2026.12.03.04.22.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:22:50 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:52:22 +0530
Subject: [PATCH v3 1/6] soc: qcom: ice: Fix clock unwind behaviour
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
Message-Id: <20261203-qcom_ice_pm_enable-v3-1-86f79ce468b5@oss.qualcomm.com>
References: <20261203-qcom_ice_pm_enable-v3-0-86f79ce468b5@oss.qualcomm.com>
In-Reply-To: <20261203-qcom_ice_pm_enable-v3-0-86f79ce468b5@oss.qualcomm.com>
To: Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Harshal Dev <harshal.dev@oss.qualcomm.com>,
        Eric Biggers <ebiggers@google.com>, Ulf Hansson <ulfh@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Gaurav Kashyap <quic_gaurkash@quicinc.com>,
        Adrian Hunter <adrian.hunter@intel.com>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>
Cc: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-mmc@vger.kernel.org, linux-scsi@vger.kernel.org
X-Mailer: b4 0.15.2
X-Proofpoint-GUID: eO9UFQvT_QiVlebTDd6BadWGbupBksfm
X-Proofpoint-ORIG-GUID: eO9UFQvT_QiVlebTDd6BadWGbupBksfm
X-Authority-Analysis: v=2.4 cv=ZsJ4uN7G c=1 sm=1 tr=0 ts=6b115f1c cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=ctY5mSvDS7tt1LxwiYMA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfX3vSth+mRh/i/
 UqdlezDDxGpMaNAax5mLYPxS0uK/msxxpokpDbvsPlFV/fGCkxlPLYG7bm1jdv8hoLK+l/0GPiD
 ITQxrbaC4y2xNCAU6rDyN42B5IuKH0wcqK016OI4EtP+OzyEz8IbCzyL26G40dNY0lK8h6OWd63
 soUwatBryELshagNF71PoaNQS2VF1+XBGPHDafkFfFGOgINU/y5ZEx4HonNQtNo7ZeVgNAuNnRS
 R7QyVBzCAxGt2QkE3MReKtQD/Gf4wVuBVQQIsolZ4vPuiunVI50K41+FaCfmL5sT47aXkGZzzC/
 SCEF6OFHycmJ7V3GH5lA6IBCLmSz4qSl+U78Cgoqb4bmoHtk5d+xlwNOqDYwSEh3o7zoNFnWBjZ
 iPw/gQnxIo5IG/GiA679pt7pZVD/+ivTHXLZltYSKXNOaGnFmm3ikW6vgk+7ZjhwBbsE7072io+
 uRZNgvUctQO0CoYQdGw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfXxG7BaLIrnspm
 6Opdz1Hy6aL4a22PtN0vW44dCYTdMK8O5z/afvUj95PNfRe/Bm0rBUCd6eu/1PBJKvzdbpFvpq2
 6AMkhXDtO5Lt/4yb9YfTUk6hq3NKJcw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 spamscore=0 adultscore=0 malwarescore=0 bulkscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030049

If enabling the optional "iface" clock fails after the "core" clock has
already been enabled, the core clock is left prepared and enabled which
is wrong.

Disable the core clock on the iface clock failure path to keep clock
prepare/enable count in balance.

Fixes: 0d5dc5818191 ("soc: qcom: ice: Allow explicit votes on 'iface' clock for ICE")
Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 drivers/soc/qcom/ice.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/soc/qcom/ice.c b/drivers/soc/qcom/ice.c
index f9ac45505908..65114fd76f77 100644
--- a/drivers/soc/qcom/ice.c
+++ b/drivers/soc/qcom/ice.c
@@ -324,6 +324,7 @@ int qcom_ice_resume(struct qcom_ice *ice)
 	err = clk_prepare_enable(ice->iface_clk);
 	if (err) {
 		dev_err(dev, "Failed to enable iface clock: %d\n", err);
+		clk_disable_unprepare(ice->core_clk);
 		return err;
 	}
 	qcom_ice_hwkm_init(ice);

-- 
2.34.1

