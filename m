Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441415;
	b=rQ4qQA+KlwKyVJXwbYQJ4vn75vUOO9/PDUfw/yPNlSwJ5mfUyLCOfQ9OQzk+VrqcrmTZ
	 KwDqPDElXrTgNH+zL6b0uavrtUERLXWD6xaM84aSYPExq4sde8XxU1960Y2EJjYvHJEVp
	 IAKL3QD/s9c6EK0zbOqv6EV2WBqtOIYI/i0YmUtbXKw71hZlvoGpvEVvWMc66zXqGkqxj
	 D1XlniGgK45oLVLGO7Qz2tOvvIRciFZ3g2BBemHmsjUn6rUEC3pgYPgM1wc6Lr+dZQLjQ
	 QV1/L5yfvpZ1b71KOqbUU1nSe5IABc7fxQM9tI8DlC7haRwr5+0QnAGU1dUjYqVtCLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441415;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=aVqbXmvoy//zBMWo4McETxlceHd8QVKDSorzAFttWcc=;
	b=wLdNkDbVEFZ4hG0iSV9QJ0eprP2XWiwKlIEib3fqHQeUluZFWzMSxON2u4xGjAwBAeV9
	 jGtQP6x7835UvmiMtv0/eiK5zv7EdxKUqkKXypffUGZehaAnQv3iC0AFPFWz/rEKiTmC5
	 ToprNlkWEAY/LOCimz/lnRM9Xi3HDqYbkhcFjiO1Vgzycupvlxt5LvuYapKliLUOuft2v
	 ilpv+yoaB2KPGNiES+S0Lezk34FAQa6IguPeRKDu59sTRnc0Z1tJZT0T0NhyX7CEDs/o4
	 ns8NwHIDIHvvZVeCHABvatMSqLWJo5XfNthziCPqwztHsoQcUMjsZD1FkV2Ieeo/HTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="o/PBRkAz";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="cSf7Ti/G";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88C3F606A329
	for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 17:16:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88C3F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o/PBRkAz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cSf7Ti/G
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFpKpO831852
	for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 17:16:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aVqbXmvoy//zBMWo4McETxlceHd8QVKDSorzAFttWcc=; b=o/PBRkAzmKD072cG
	XY8C9k9tl2npKtWAv5rLrLULM31og4qR8NQi9BZ5ECzy2E0KBNVklQ+llLG2CuDI
	JGd+7nCo15kDIftpkCejZxfbcOXUxSFpU55o2YgFY1Gh3pIUZ+R5Qs/dppFFCKwb
	C3FxBndhYHpuAmf9BLcE+178RGineG6/Y0oe/Q5ZVCpJmmKmk1SPTUwlOoN8k+MJ
	kONlTh8m0caRgvpCP4b2plk1T5KC9Jw3OXSYBlJ+4EM4aXo/Wqejc4kKxrXE58+6
	1Hy7TsKiGfvpGeKEZx5arFQHIZhilIQifM5NUhz7L58UknTr76JnD1moWgmNxVkm
	6nNdRg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0hxa6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 17:16:53 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b42ebf632cso1924264a91.2
        for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 09:16:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797441412; x=1798046212; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aVqbXmvoy//zBMWo4McETxlceHd8QVKDSorzAFttWcc=;
        b=cSf7Ti/GaV9cPK6aztmeWXPrOkmHYMxrBSxoXEeexqy8t9+R5WwJeDgcHT82/9+MCH
         JlOORjxgq9sdKelo68Bk5le0K/pC+ZwrSWRqFEFtClJtOBZxmTg/lr2BztQCd+F6lNMk
         MdvjiTTLdN/DyKlCXxagpXsef8Vv7ky43wjUz91OIteNvBSKqfhzguBY1vGeqewYipjS
         bWrw9SZB73cSRH/7uw/hg2nxB68eUaWxlOjagzdFlhRVdDpkhLXYZS8s0kmoyw2YR71e
         7Kkzb7aI0C+c0fmJAu25BMH5ayxXFOsZ8B187GsIFFe1W9DRRo0tq0uXkoyANmrmbR4K
         iPgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441412; x=1798046212;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aVqbXmvoy//zBMWo4McETxlceHd8QVKDSorzAFttWcc=;
        b=eoLlu/3GvQD+5+sgU9G4BkkxQtSv+ZZuwNiFO0I7y0k5GbUXqYwcLUsG8Obikq3PRr
         wVj2bM4YPfL5Vn3geGbaJ8GQdOhvXLMr4kf+StmPwyB7YHRkwWkzTb8vl3RBUShMcSki
         t1DWf+B2Eyeni+cv/s48ic/1qqIKHn2EEociBXiooNw3WPZG404vD5rST9a0tsQKDRFH
         bjsY5jgh2UdOj+6k8ddDqHgfm5ikD9656cxWqTBAiLqyrQWtzUF3S3w0GoTaIqWZ/gDl
         LtxGdCZEG7+fKMlwiA5iNAEaTcOAA657LfPX71pxyzOTCthIVZ8wRnluRwZvIR6TT4cn
         Mwyg==
X-Forwarded-Encrypted: i=1; AL+hErG3vNR+TqhSLG5/bLXcY4cktymtYD78CjuF+9eRnkjDxnKUgTPZweVseS5XC7umDwxj5FZyUcnx0oJd@vger.kernel.org
X-Gm-Message-State: AB4q+uEDX8JeIyoC3+xDEmG//P8m73BYKwx2r2XtzJV4r+TmzpBDQjRb
	3tbkFguYb3P5rSlo0j/xRBqe0yuWf/mAFGw1uNJW3vetKbZdORfk8W3ESmt5nZ8LdcgV+hBj9mT
	+E9tX9qerlncRrVrmnwanddLVjqogIZpnapwVynkl98vp7BsK5ngC45ddLYbZDhrl
X-Gm-Gg: AZFdTZc2MNPqYCNgeLD0LRJeb6ulpWx3Z6kl/2j53gCewHAkq6I4Nidlafr8JORDLhH
	sWsDN9FcN6SyU37JMQdRvYO9eVq6TnBpLwgMGiw+7RfLoOmLnUskoLpnN4zwXCSe4rqDMILK3or
	2IdF8CFdbmj61J69Z7EKqi05i6NIMwAnbQNA6fNUlGVv+PK3PlCoyIKxdiw89tNnl6xOL8W/gD6
	Wee7+KnTHRn+jXtbJ93YuNPGzYnQury2IbeptErLLM0elyaSeWqLPPHM9XyBBtnTRKlM2TOLw3Y
	O/QfQybcXz4U4LONyL6PjM+x5QYrJh/90D3qvsl4sfx7tJpdqMIISpBYH+c4jP5B1ndoUgjYSmB
	8nO6KIzAn/5/S+kOSxHHVz6O0/K9r097pap7bR5+HIP6Jg+HITBSjcN1wrMlxq1if+oBWqzHwNY
	hrh+qic+rfYdB+bL1n6A==
X-Received: by 2002:a17:90b:39cf:b0:3b8:6d65:d43b with SMTP id 98e67ed59e1d1-3b94604b302mr2688931a91.50.1797441412146;
        Wed, 16 Dec 2026 09:16:52 -0800 (PST)
X-Received: by 2002:a17:90b:39cf:b0:3b8:6d65:d43b with SMTP id 98e67ed59e1d1-3b94604b302mr2688895a91.50.1797441411627;
        Wed, 16 Dec 2026 09:16:51 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351ee680sm11806311a91.9.2026.12.16.09.16.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:16:51 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 22:46:10 +0530
Subject: [PATCH v4 2/7] soc: qcom: ice: Wait for HWKM BIST to complete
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
Message-Id: <20261216-qcom_ice_pm_enable-v4-2-2c5ffbbcb1a0@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: vctrofpSnJ-OR2gTkmJEpwTpQQjDsJ1K
X-Proofpoint-GUID: vctrofpSnJ-OR2gTkmJEpwTpQQjDsJ1K
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b22c785 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=JtEK2LMLIELB5vQj_oIA:9
 a=+jEqtf1s3R9VXZ0wqowq2kgwd+I=:19 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2OCBTYWx0ZWRfX9uNiIc0A2PYY
 UIgedjtcfgL/rS9Qgtj7Kp2xXqnOstnKdo4AYzCZmf8TKPoNw5CYWoLhuDpehZK1Is7zyMZ714r
 vHKiIWgwBAz4bTCv9kKSrx8q+gbNY7s=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2OCBTYWx0ZWRfXxfUPMkn00hoa
 MblCgA1dG4ukLR2e4EYP0RUswwUQx/rz5tKFcojSZfUfo44lcEz/j2gA0iZ3XnvwgYgnC1JxuDQ
 GF3KyveImVSCV+Z6FOKxdDzKyM2MOJEmbPHh/Fw3bA4NY9ZuiCAp88M094ePVj2e8J8w/BjGkrd
 6U0GBzaCA1yDrIKRdZFu9FV3funNp3/W+2/ebA2lhW/5nZ13x9a/dJAfU2Yk6FmpY5Ew64P6sb6
 QHkqV8FsGvM/CpFLGVkzRY6UEtaBYtUeGcQxfGdKwPi2BqRGJEgKHbOrE5lXdpUW9dnPbu8EfDo
 f5aKbwxqGIEUa8bDxbjl7DO9f1IqyZDn7TtS1uAGgXrNCImp1Fj5neFUsQsdtBZDTDT52ef1wtz
 jY17rgXL5yG4gXNhkZ0RbRnyGi3n3YQjIRI1qJtcf97BCm1Q7fD1QYa1PynKg4EvzJaK45l3VJw
 cHi2/XjFr7vIDa/fo5g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160068

qcom_ice_wait_bist_status() waits for the ICE BIST to complete, but
checks the HWKM BIST status only once. The HWKM BIST may still be in
progress at that point, causing a spurious "HWKM self-test error"
message.

Use readl_poll_timeout() to wait for the expected HWKM completion status
before reporting a self-test error.

Fixes: 7cc6e0c34b21 ("scsi: soc: qcom: ice: Add HWKM support to the ICE driver")
Cc: stable@vger.kernel.org
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 drivers/soc/qcom/ice.c | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/drivers/soc/qcom/ice.c b/drivers/soc/qcom/ice.c
index 65114fd76f77..50211e428a0b 100644
--- a/drivers/soc/qcom/ice.c
+++ b/drivers/soc/qcom/ice.c
@@ -229,6 +229,7 @@ static void qcom_ice_optimization_enable(struct qcom_ice *ice)
  */
 static int qcom_ice_wait_bist_status(struct qcom_ice *ice)
 {
+	u32 hwkm_status;
 	u32 regval;
 	int err;
 
@@ -240,19 +241,24 @@ static int qcom_ice_wait_bist_status(struct qcom_ice *ice)
 		return err;
 	}
 
-	if (ice->use_hwkm &&
-	    qcom_ice_readl(ice, QCOM_ICE_REG_HWKM_TZ_KM_STATUS) !=
-	    (QCOM_ICE_HWKM_KT_CLEAR_DONE |
-	     QCOM_ICE_HWKM_BOOT_CMD_LIST0_DONE |
-	     QCOM_ICE_HWKM_BOOT_CMD_LIST1_DONE |
-	     QCOM_ICE_HWKM_CRYPTO_BIST_DONE(ice->hwkm_version) |
-	     QCOM_ICE_HWKM_BIST_DONE(ice->hwkm_version))) {
-		dev_err(ice->dev, "HWKM self-test error!\n");
+	if (!ice->use_hwkm)
+		return 0;
+
+	hwkm_status = QCOM_ICE_HWKM_KT_CLEAR_DONE |
+		      QCOM_ICE_HWKM_BOOT_CMD_LIST0_DONE |
+		      QCOM_ICE_HWKM_BOOT_CMD_LIST1_DONE |
+		      QCOM_ICE_HWKM_CRYPTO_BIST_DONE(ice->hwkm_version) |
+		      QCOM_ICE_HWKM_BIST_DONE(ice->hwkm_version);
+	err = readl_poll_timeout(ice->base + QCOM_ICE_REG_HWKM_TZ_KM_STATUS,
+				 regval, regval == hwkm_status, 50, 5000);
+	if (err) {
+		dev_err(ice->dev, "HWKM self-test error, status=0x%x\n", regval);
 		/*
 		 * Too late to revoke use_hwkm here, as it was already
 		 * propagated up the stack into the crypto capabilities.
 		 */
 	}
+
 	return 0;
 }
 

-- 
2.34.1

