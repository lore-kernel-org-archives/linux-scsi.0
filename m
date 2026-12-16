Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441421;
	b=k+vXhO1OEswC2R0dDt97tFPWNevsA6b2gTIXdSU1oCloYPLdaLsntJob5GxlhfElUGWY
	 aOirU5a7kHwGUuV/EGt2Nr04tySaPYie7FK49FEekiqe87EqCxGDSLaS6ohwsXHgA2i5A
	 MET08/iHWjxbgnuGtrue4sXW6QPVdRIAZkQKncG/WA9LMyIW7SZIPMdsosAvPEmv+Ilq7
	 sSQpcuI/bPDCl2ZkR5ehuaCDExKhrrSUwrA7Kr7kkgUyDkxmF+p3aDn5Xnu+WUgqJQFUH
	 2vd3TmCueG8eWQhDQSMdN3hFK0BlDSidplk27+qUjuVln81lf5XezdQ9cLl9SSJxyGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441421;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SyOVVLZPhV7sWtBaucgiF0kfITj2AyBOf0ddvWhwlWQ=;
	b=cxrb0zoApQWjJ4tJhjq64lwPy8TKluSi905VfpmYDRxwDRJvSe5cZMpXdmtTGvtb3RYk
	 0UdZfF1LnHUWMT4CAEuTssmcLjJXAosU3LZ3YfSJyzeGr/jFCHmZQglxWwAEM8ddWrBXM
	 CyMNWbss6WX1BIvSnJ0PhJ/lgOwT09UN5QKnUwY7388jqXHtJv109Nd+1Ng4Mv+09yvZN
	 c+vcpW7a8n3yEq3l3v+Cjq2xfm/UNmhBiYlO4yHt0mpolYNup8eD/LjrxdSKWMHRSRrGm
	 sB8f9c7rxB4GTP1Ts6V9OLIO6RjLh/JboCArh3N6vuVHbznx9TvDvO8GXTL+XU3YsaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hwAT3ZhF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fxso0ljK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71BB9606A321
	for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 17:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71BB9606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hwAT3ZhF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fxso0ljK
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFpnaq1467458
	for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 17:17:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SyOVVLZPhV7sWtBaucgiF0kfITj2AyBOf0ddvWhwlWQ=; b=hwAT3ZhF8t/buNdR
	QP6SCT5S6vpR7LOuVRKjt10V/T0Z1a7ewNxqWc4IMwYJKIYckC9YCaI+SKHj0ljn
	gwLX9XgoK+UqPZ3gC3RWhjT898KZS4jNLQ/KzqQ9jCD6gEYyZVGAsfQj+s2Hgu03
	PptmTKWAjFyVYRAyiOyKJMB7euyKToWLu0pPQggSqiT2Mg41G83H6KglLGHzCB7P
	sunwzuAPZslj9ppFAXd9/N8TKXUXNDGpT82QB0ZlPg+WQPP4imMwXIbSGO8TRcMy
	/rHUt2h2902aizqt7kmcTdItGEzL5qx2PtvBoU4aCNHzcQQ6KhzYXqllZEuLcZwU
	A42u0w==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1u067-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 17:17:00 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b9618804bdso37127a91.3
        for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 09:17:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797441419; x=1798046219; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SyOVVLZPhV7sWtBaucgiF0kfITj2AyBOf0ddvWhwlWQ=;
        b=fxso0ljKeGcdMn0GeWb+FDoMYTFCOfXYyArRtCgns+t/+zngxJKB768AMhcl9f+Lc7
         UGIbPeDtrsOyAoecVfS79laICSIoqnddfh6QRSVbG8CuRKCpOQCEzmss1GoMGybAg3vB
         vWmgsVmGxnrVcv4LVrcoowcI7zaeqkffGqI9rHeNLqtmSSWGa0SboBW6lPlJErnQMpmp
         +ssz4d0U8Pk4MYiA4+oh3xaA8eT7Kf9gQSF+ZfcvC0bzumTu6E5fdCBc2BtUdbk4sRVo
         6QN/4GlQAbCGQsJfxOzFWgX1gI/B9ZEketMHmvk/FDoMTr8Pdu075wL1NmuRYjWZdFqm
         QZbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441419; x=1798046219;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SyOVVLZPhV7sWtBaucgiF0kfITj2AyBOf0ddvWhwlWQ=;
        b=DMsEg7zehFkg34ejAcIkljN1EsifAVpPh2o/P+ROI5BgWQ/OfUrOZNY+ngnxuv+oFJ
         tdDxQRdJo/sNnHvmOlqYLqLqj4foTgWreyLt2WFQemLnk+NdVaVlLetjPZ7NVzbMuWGT
         FIM6QbrY7xWaKyuCI010okvLVngNZbw016Yd1/kfQrwCdWAH2wsxkdzU2X0mqson3vJz
         bonCgiy3eiGAmrQD/up2vtD5+XVrtNsQ15XAfI0HliKhOFyDcWN9bC5lKzDpkj7QRVbJ
         idk6akiPwfhS5O7ZwgPR9bW+sxH2RPEoIrOWkNM3J8e4X3kWx/9wLiobKuKnu5cf9Yrl
         fPpw==
X-Forwarded-Encrypted: i=1; AL+hErHX6q/IVXZRF/ckq7PDpZ5vC/islDHpXdauBrLzZ63s9VeUbRIvgIxuNa/5n6aeHEnhTIpJlNGpZagx@vger.kernel.org
X-Gm-Message-State: AB4q+uHM0imaaKKDcvi6k/CPudj+c2QyY++IewdJn8aHL3q/R6d9ta8o
	eR5faJvsl/rbSRRL5JCkoUhMC3QNkcGbLWXQnZ2rFUWPSM2HI1DPEdcEoEkVqzkzHllD2WFkBge
	JpU7rkORH50/M7VBGH3JdlZxNNvERSMcfNXaBJIRrbfwpjuQyrJdp6HybsKwHUT6B
X-Gm-Gg: AZFdTZcb+UAyn56gj34N9G4HiLJWwZcg7mMik2vqS5kaaRVE5BaOfYgL+QKZMi13CAw
	iPkdbHfEonKz9hSnGGRtXiQA/UPXqnuFej9ZznI+PF5vyNGvriq4L9LA6ENe+omh5Emc2v2bTBz
	T0lPqWiK0xbFIfepDgpM3VK4PBpjLOvMHccH4kKQb8Klv0L8P/JCSynD3AYGN7/w8SHDNET56Sl
	jGefY8cQGQ4VSgfjRqQlYmRZEEVdcPFDvubzSQO+Xo04Ciq+K+v/AT2CFThPm9I83FF9pA4p5kb
	w+1myJGVOs2Mf6IhZbNXlKGaSaW0G8tO4HFDuzwr4HiDdoMh+IOLSv6Qr3CGWnLegLDqUiLJbvS
	MVQ8eOCE/wJKXaLWTjzVP9fqHIxsvYnZSG+8Os7CXbANCXZmbISArwJANnKHMtwIHSZoB5sAIlf
	CM0kmZrokgZmaWNjKnig==
X-Received: by 2002:a17:90b:3845:b0:3b9:4877:abda with SMTP id 98e67ed59e1d1-3b94c73a09fmr2730367a91.5.1797441419238;
        Wed, 16 Dec 2026 09:16:59 -0800 (PST)
X-Received: by 2002:a17:90b:3845:b0:3b9:4877:abda with SMTP id 98e67ed59e1d1-3b94c73a09fmr2730331a91.5.1797441418691;
        Wed, 16 Dec 2026 09:16:58 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351ee680sm11806311a91.9.2026.12.16.09.16.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:16:58 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 22:46:11 +0530
Subject: [PATCH v4 3/7] soc: qcom: ice: Fix error path on resume failures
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
Message-Id: <20261216-qcom_ice_pm_enable-v4-3-2c5ffbbcb1a0@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2OCBTYWx0ZWRfXwli9iu9f8W5C
 5q1gGzgtecCMFnThChqpgnDTRNZUMHJuwav290Hh/Tgi1VgtFulY5GafAo5mkSFhrLX+b0gZPqb
 iMryPfr6qsKHYTjR5ex6t1Jk+S8gtVfDctLTrd8XRCodbRevrvplb6ci9FYwgkCH+j++KU5gxbD
 IpGB50B2gPdMQdiyJanuXu0cw31aRCPc+RcXSm315/WigMP79xGViC6s592/KGhoxrkRx/aJ6s7
 ZtT4xVPfAAWHABwb5XyZXp3sVcV0qyoHBLdyFn+kZOTSvYEGsVv17/bvcgUIbYdxL3J5acUIBKH
 I/BEVTa8NRgk1Sg73XyMJZddHHZDsO08Jw41TxzObU2P1CQXRykWgvU1rxht//bUDeNHu0k4kuR
 pTWVH6KJvy9BU3cx5kocLHrZKUEpKGwDwp6JsJODQAxOMBHzfVBbxXCSy0/1qLDArWX/dPBa2vZ
 nzb/mcxyJOkI2wWO94Q==
X-Proofpoint-ORIG-GUID: h_M7WTM65dJW79FZar-PW30XkGWLgn9k
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2OCBTYWx0ZWRfX8kl8dF7Rt4LE
 mBtAKAyLQaIFetGTSXrDwKZzpBa2jdIqcvpzB3lbBUWXnqaeZzwuBfJbx9VZeTrZgeNOnW1t5L5
 0LV+lvfxXHVmBB7c/1eZiCUAWvJYFrk=
X-Proofpoint-GUID: h_M7WTM65dJW79FZar-PW30XkGWLgn9k
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b22c78c cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=XPUVvQuQpbHyghfjq9QA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160068

The ICE clocks are enabled before initializing HWKM and waiting for the
BIST status during ICE resume. If waiting for the BIST status fails, the
error is propagated directly while leaving the clocks on and
hwkm_init_complete flag enabled.

As a fix, disable ICE clocks and clear hwkm_init_complete before
returning error to the consumer.

Fixes: 2afbf43a4aec ("soc: qcom: Make the Qualcomm UFS/SDCC ICE a dedicated driver")
Cc: stable@vger.kernel.org
Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 drivers/soc/qcom/ice.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/soc/qcom/ice.c b/drivers/soc/qcom/ice.c
index 50211e428a0b..d2e1dd88219c 100644
--- a/drivers/soc/qcom/ice.c
+++ b/drivers/soc/qcom/ice.c
@@ -334,7 +334,15 @@ int qcom_ice_resume(struct qcom_ice *ice)
 		return err;
 	}
 	qcom_ice_hwkm_init(ice);
-	return qcom_ice_wait_bist_status(ice);
+
+	err = qcom_ice_wait_bist_status(ice);
+	if (err) {
+		ice->hwkm_init_complete = false;
+		clk_disable_unprepare(ice->iface_clk);
+		clk_disable_unprepare(ice->core_clk);
+	}
+
+	return err;
 }
 EXPORT_SYMBOL_GPL(qcom_ice_resume);
 

-- 
2.34.1

