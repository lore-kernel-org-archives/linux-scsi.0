Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441408;
	b=HzGvma4O399zlAs0GVEJAFUvoWtfQZ++zwfNpp1Wg40UnGUJFFrVp4LSHP867+rUwJIB
	 aybJpsIaSl4Nbrm4Vv80dHHIGTDrzkMczRFvilGdNvGXsKrRgWXjzGZhkTeQSxlBjTEVi
	 T0e0XNJXUkvB6/tB/+Yni1kq+W/bSHrytsBnXgWsGQyXF2YTGj4Z8Nm/SRhuMG3n7Q1QL
	 vMaZ9Y83Lw5daJRuzo99BaLv5fZlnQCil8K7AgdH8E+qW4KEZSWpY3Su28CzDad4De60L
	 I7uUoNCJ8HOylr6PY/bb+jJUZcYYzmkmA6Yy7peQzxaZjmvjRdatN1VbblnuYC5+VNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441408;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1R1CKjRVX/pDvgL10AswFIxeygHbr1yU450CZSbLnIU=;
	b=E9ooWbqN1ZE7QCbsDntyCI5jmWnD8UUTqarIud8uSNV3aqP0KNGSK3xwFyyNTA1WKxby
	 edR4fVhHrTUWSvio/OSox7EYlsXuORPGHvC9rvkv5Wkp7bJJiTd/NtCLfozY5TdC7NlJ0
	 Faqz7KPr+jgSZW5m/A9YjIvxGSzQOhGFpSx0rokG00AnwgjtJlM4QD7+iq9g6/29f75eF
	 5Ri5GOnYL59LhIyYggLatHu1E9CDFK/kduw7vDzan1b12eKZLkI57n65ale5JWa/EtJTE
	 ISW7g3rmH9f50qpRXTpwKqPG7uRSwaPb08QO3CrVFRyUiU0FAn9S0NiG20iMARIwbHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oUjmLQOK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I4YvdfDH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D6E0606A31D
	for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 17:16:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D6E0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oUjmLQOK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I4YvdfDH
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFpplP1467554
	for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 17:16:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1R1CKjRVX/pDvgL10AswFIxeygHbr1yU450CZSbLnIU=; b=oUjmLQOKWg37+d1y
	8PMkMtlAAks/OoSpvjaQcntR8hD8rH9Q6mwKLS0hwVcq1vPl+V+jtUTlF2QXvyqV
	mVcSKPcVp9hgAG3krdDxq/p65e7s0G9mPvLKPS++RXrFXvDTcu+WY44X+ZkSsZTA
	VT4mwKZxY547ku597TlEiIbbBbWK7y7mpvnd0afDHdb8iAbsBPLJ7bfLXiLvQSOX
	XoOsHogTo6B6t50sEYfa+CjSopTPPpHAyRZpuub+pawZFAULiDqlx70cp33BLNgO
	m9UJ1GW2okYI7Xe7IqndWqeLOElhpt7YkoHPh/vkCxeN/r637QC9264rxG2n7s/3
	Pag0ew==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1u054-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 17:16:46 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8eab13d75efso1338589b3a.3
        for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 09:16:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797441405; x=1798046205; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1R1CKjRVX/pDvgL10AswFIxeygHbr1yU450CZSbLnIU=;
        b=I4YvdfDHSECjqpLWejH4B/Nb7QIIIK6zZZLucUTgbMzX9Yd02/iYTxn+zC3z/KNs41
         DDkrDRFGr04aELZmEcQQbnn3dTOoem2h75MbjLebZbqwjERGN0ULpwjT/n9X4CLcw73w
         +SWrV+g3jiP21cqageqWqB2DqE5zFGJTktxdS1cRWitkt6OOhKe5fK+vhqIhXxxfnrOU
         w854HNjRiyaFf2jMWMnyI4mR8sPtzKXmEc3IMdLoxGBWQQ2Aadce48oKpMUCApdigneN
         Wc1DaPO8+UhQbBpnNmMwOKszXepu/zBFp/whURIPCRVGP1dNfCwuLzyOFYgyW4fEqf+i
         Nagw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441405; x=1798046205;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1R1CKjRVX/pDvgL10AswFIxeygHbr1yU450CZSbLnIU=;
        b=o8c55HuQzCKN8tUqtcooBKezGYyzxNPPyq+YqcQui3IIHBIN7UygdMMhaRxtZJ/PvK
         H+vvRprRzmPNZNhM/8ch7jlqUE6zaqSiCacaHp0Nt6j0b/LF9QHjgU5JeZnhd0mVHrDY
         ehKhZElc3X6EW9dHPlUBB8w7AgBG5MoHe7H0x+1yMJfuvtvZyfas7o+AWdjvrGXz6x2L
         StFIthCGoN3In4XOh2FRVaaOKebAqYRxVTG6ksRp7soXRN22nL1bYiw4QajX4qf2B53d
         aDxUnKEof24Mmez+7gLmNkNUkM7T9ZphqVhYj3k1/Iau2YdBEYJFIbZENKTuFTSO1KLW
         P3FA==
X-Forwarded-Encrypted: i=1; AL+hErHQOmaWzPsnclVzUmbqyvzHJWHiYpgR5JDKGAQjhtlXoE4vi/n7H+6M42flkDVPQzulbOSQKSzsPgRz@vger.kernel.org
X-Gm-Message-State: AB4q+uH5XO5NQ1Nxdw5RCw2l7c3KlpuktcV3/n4G970i/VmTiwMAkduw
	QFBVe8CaDk1lEeWvXrzzAx5RIWunqGz/9Z+5F+JOsANTnCuWEbicfOqPmhhZxDWi2c3Vs1K3EBC
	UhXyIBB36QVg8Jyn312ixOxl1fEaFORxBvU3v++1I8+2qaITq1Uch9E+4q/BkI3A4fwRPo2lM
X-Gm-Gg: AZFdTZdBvWXcWRoBqe79l+dqel5I8O+jstx2Kw1z6NSaH61j8lGaVaRkJGADQ5YDuEI
	2dNy55tHAbi2OYmE7TvNsPxdhEHUN6dp/AcLTf0hidD1rxSY0UuS9NdNy+psi7qt+X4e/Cnntpm
	Qy6KUlkQYM9SUAENcAumiKSvj03b+Cll1JJJULYLlc9vdrTpXDdG50ksVrH/TV4Ji1VOacsWrMw
	7mUTWh6uBR1aYVZjmd9ljMf/zMvNNVj7Dc3qBNvyFalv/+D2h7Ht2umq5/W/fZujPFUtkgtYB25
	1HRchAKbZCryxEnk5G3Wmmg8rlRVSlBAJ+vtCJVX1m1Xs+EDraD1ADpiOfaK+EefpivAl3uBlIJ
	SXn/ufVC31WbOEop3r+65hM7TNRaSHi3ZhOo1MRqlDhOzVbyNNEYU+EVJ5MqrzwxmRfwoFKVYK1
	D3THj5oUV9MbpA+PyeGw==
X-Received: by 2002:a17:90b:4c8f:b0:3b4:fd89:5f57 with SMTP id 98e67ed59e1d1-3b94c940a9bmr2609761a91.35.1797441405090;
        Wed, 16 Dec 2026 09:16:45 -0800 (PST)
X-Received: by 2002:a17:90b:4c8f:b0:3b4:fd89:5f57 with SMTP id 98e67ed59e1d1-3b94c940a9bmr2609737a91.35.1797441404522;
        Wed, 16 Dec 2026 09:16:44 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351ee680sm11806311a91.9.2026.12.16.09.16.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:16:44 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 22:46:09 +0530
Subject: [PATCH v4 1/7] soc: qcom: ice: Fix clock unwind behaviour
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
Message-Id: <20261216-qcom_ice_pm_enable-v4-1-2c5ffbbcb1a0@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2OCBTYWx0ZWRfX2EADyzQtCdvt
 fjZnykde1+Idf+7MoQcRCQTmVPcDCKHs2WWAH68KvKWq/fKVNG/yUi+Fd7Jfr1fThQfvWCrxP15
 SicBVMcL1MJb43P8KCTOBi9BUodnp2wmzqSBMtVCiYSXmlKRUcCWwfdsRb6hiPQP25PKb1WZf7r
 tMQ1qn6Qs6JD+RukQy1yGIbyt0dh2ws8FwhzQjWC4Uu17ePz6DP0RWgpqe5bPYLSi95A6ZLneEx
 jY2BPSGZpVNmJ6tyyqq9tRZi3eERDjED/l3eflSzh4XIWMcrPy38rmDEQtVWooIpVzv9SfbgTKo
 pPo9lWCVZHavjBSj/n36B51LmMLq72Gqn41zDFhaXPRY5VSiglEN8B1+9socXurgubjgwffKF4u
 GZluqo5xRdeWzQPwE7M0ZOnTfYX7BGRszc+ROB39owzzBEGxBmvehkfzboUl3rqKpvQcgPfYqUI
 Oul6lP5XYcnQ61npfmg==
X-Proofpoint-ORIG-GUID: UEQuKCLn3ICDUw35f-7qnZpTNvktvf0X
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2OCBTYWx0ZWRfX4IIIl4hd3ZAW
 IJbOjwgoA1+Z+ZSmo1Sxr5BzSJhTPAzwgjMnzzj8C2FC9Zss7K+Vs13hCm+ZPaKfdyQ7mrCXkxG
 hOruYXxqDSiUEUU5gPPI+iX9M5FuKTY=
X-Proofpoint-GUID: UEQuKCLn3ICDUw35f-7qnZpTNvktvf0X
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b22c77e cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ctY5mSvDS7tt1LxwiYMA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160068

If enabling the optional "iface" clock fails after the "core" clock has
already been enabled, the core clock is left prepared and enabled which
is wrong.

Disable the core clock on the iface clock failure path to keep clock
prepare/enable count in balance.

Fixes: 0d5dc5818191 ("soc: qcom: ice: Allow explicit votes on 'iface' clock for ICE")
Cc: stable@vger.kernel.org
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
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

