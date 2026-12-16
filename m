Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441401;
	b=0n3Fv+GqgxKirIvE5BCbFFeIs/TSx99ljPT/BcnnEheNaXox27sQcpAJ+BtMTl9YVFe/
	 ijk+FljtMbZY+m+s2OqB7aB6TG/Ua+l37TmCFDapnwpvo8xp4Z9oNyS0O4TCkgDM7AK0B
	 OWlobdXDHpFNqH1xdjhur0sBlsEJ0PttoUIbjQY7pco3t3j+DjPKp9YqoectkSIQhZS+R
	 bEofve4KGr4332tysFkOHD2GxLhZzECXpU580DEp2C488OkLvd0MwAXwcE/dycEHk7DKF
	 I3AxSZkd52u0zZ5C/zhpYrmJadJz5UZ0GyewqmOBzbWGcWc8evFii7NHvAHLp24xJ1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441401;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lRTkil+Z//6it/ILgnl0aR4Hfy+IO5BHaAVp0fNMPng=;
	b=aDlbjbxEOV7ZDWN2mTI2ZVEMxw2vIcHuu3wiFwBERG5PUU26cbxjMWWU5Imz2uBYUyQn
	 lI9r1fIpdlvoGA/JLVrBj46PUm9NCXAQnOutu/AApPxFKeyOQEyeNKJl+MgzvEGxStF8Y
	 vQ5MhVWxmvPqKbLMiJ8a8OKsDazQD80x44JCn4XhqM2f3MjiK8Dk2wn9OpOMjhNxieLNa
	 Fz62vQVQ4RkcxxqiP8G8md8DQIVwRcRKrg+lKrKhs8/xjTdwHbTMMEgEpm1QWR/JYE5lO
	 SzFepI1irHVil9+IyXKP0uuDL6IX2nd7L3OPVq1iV7nRXbchf3gZmpAicunzBjIgaug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V4nxmzSx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eXD8tHDj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35E46606A327
	for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 17:16:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35E46606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V4nxmzSx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eXD8tHDj
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFpmdd1467454
	for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 17:16:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=lRTkil+Z//6it/ILgnl0aR
	4Hfy+IO5BHaAVp0fNMPng=; b=V4nxmzSxpXGQfBOtCYTTxDOBQaKKnnDQThIpaE
	BOm+QeOUBVcYeKiljNbdculNhDRZdDNZlaXH7IR9ubvbVuH+peFAt58AnALwniAZ
	gBeYFGJ3K3eeVuMK3BTFOf+cNMvLqbyD6Zgze/1UyI1idrMBHh1meSELHci0Dpj8
	GJTOmr+liaGENQ5FnQAdaFkr6EsZ9NdCSvBFrqOxP0U1oArw++l9XVoarvTeAMQf
	t2OGvxFUjBOLuxxNUkqTEtBDHQ/s+wG76mai84TX1UzzFCHPs/r3ronPq/+lDR+D
	jPvVsPWuqyraMWxD/jhZv8DCWjJ1blnL11AcGqIsgajR7cSA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1u04n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 17:16:40 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b58410c467so2934869a91.1
        for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 09:16:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797441399; x=1798046199; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lRTkil+Z//6it/ILgnl0aR4Hfy+IO5BHaAVp0fNMPng=;
        b=eXD8tHDjy9TFrHIFwbz9VXEd0/bkwvgGr4om29EMg6GdBRYtWzcZkPcQVa/yLx/g5T
         iS/n9Zn0bJDsgtperpn8ta3HNVy6xPeZCaMMMccgg27a7DWQU+sj4qjOY65LpdTRa9o8
         FD95PwYeb7+ZCknsUipRjozGEcTG3vRnNfRmmO0PGSOmcr1w89OnNahp8g+S/TLxnv3Q
         eZ4ZAzcSbBpHnXaQsZy6rXiocGTJI7mWZb7zR7XAT8f2GYw3UpmpKtMeilDHZXWo3MEz
         fyF05dQXZ047aiBuuXkWnZ6BgOruQ2Sw/39JS80FfS695Oi98b1cOpM8MD0EWkG1flDM
         iFkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441399; x=1798046199;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lRTkil+Z//6it/ILgnl0aR4Hfy+IO5BHaAVp0fNMPng=;
        b=ysiwtirVoPbgdocB3zZ2L7pm1uOthDkINqpQwxovKar93pZo/VzLuCmTiycOm9tzMO
         OpShOQdUlS9eVijGYdFNIhDiH+zKwTvxP6Hanh9CAuF+h6FTXGuqMqT3WxqpVxkFGxMQ
         JpjYB6s+84QymoOEyY6voShGCFGU0eOiKssDwMPqRXPE4D8eUK9GIg8R0iZ0vANbofEM
         6T6uGdHrODLVqQd7Xqz7eIs36KeA7IDurL1f/2S3fDOg/b8yC75u07Z+Xo17uoqHxoDX
         2h9qRJ10hUFCXxOSnGEI8Z6AGVQVplThxBATQmf5Vx71hZ8PeBzrTko5V1EYaoJLp/q3
         xRcg==
X-Forwarded-Encrypted: i=1; AL+hErGEr4vHQBnVSpYpsKNjbxQYTPGwUVDbsHYq8jY4O4rJx7NBcJMd+rVwz4B/wdyHFn9i8up0ZMQEzDkN@vger.kernel.org
X-Gm-Message-State: AB4q+uFhuvY026OxVFtD8+JoIKRQihUIlEjyRjiHB5PbbLrqQDTnT9cT
	ZQRTsNOyxdWCgCxMB1umSEGCc6gLqaCXf7drfCU5Wy6q6WdTEheAqGAWowqO2h306DcviqJPO3+
	tQcCM3OWSexBKgdUwy94LpFxyf1JRI96hPXcApBSYsZRuSCjG5dmq2+N4rekeZpQk
X-Gm-Gg: AZFdTZd5aBTdv9/Jm5JOSdnd0QCtfP2PJgqKXxAjgD59SrpT405yvBg9WJXp9WkdVKi
	IsNAbTpXIotseNTe+AUjaoyuSH0pJeidyZN9Sh44d7llNjwX+vc35oCvaB9GptdIOwbO+AdYQNB
	LrHDe3xO05i2Cfb/1FqE2PtXma3qqIU5SUksKMhmyHeN5TeMjGpoJjAooAJ+Ge8SSaG3r3XLDnK
	zEURbL/GIbII1y12kOpqJZ0+H1/W2mCgTImHgc/NsA4BZa5ZvdhKO0tfFcaSNWA7NJB5gF7i7pw
	6nN9GMyu2hFu8e6RrUYItyYQhvVmwoo31X/QthRiedvywJVgxX7UItgT7j31FOvKZFBakoXrJ8P
	MkA0ehO4zegPrnwVoUpawaVaSwq7hxe64QbctRHFTZSwtff12oj3PA5mUj7W3dUaqJBi5bqORzz
	uEraDp9aF5iifzxvpg0Q==
X-Received: by 2002:a17:90b:5112:b0:3a4:f75d:d194 with SMTP id 98e67ed59e1d1-3b94c9f81abmr2757188a91.36.1797441398953;
        Wed, 16 Dec 2026 09:16:38 -0800 (PST)
X-Received: by 2002:a17:90b:5112:b0:3a4:f75d:d194 with SMTP id 98e67ed59e1d1-3b94c9f81abmr2757113a91.36.1797441396990;
        Wed, 16 Dec 2026 09:16:36 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351ee680sm11806311a91.9.2026.12.16.09.16.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:16:36 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Subject: [PATCH v4 0/7] soc: qcom: ice: Add runtime PM with the fixes
Date: Wed, 16 Dec 2026 22:46:08 +0530
Message-Id: <20261216-qcom_ice_pm_enable-v4-0-2c5ffbbcb1a0@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAFjHImsC/33NQQ6CMBAF0KuYri1ph1LAlfcwhkAZpAYoUCAaw
 t0tuGCDbib5yZ/3Z2Kx12jJ5TSTHidttWlcEOcTUWXaPJDq3GUCDCRnALRTpk60wqStE2zSrEL
 qqyAHnsUxCiDuse2x0K8Nvd2/2Y7ZE9WwSmuj1HYw/Xtbnfja+zswccpoEaaRYJFUMuBXY63Xj
 WnlurXnDll3Jtglzo8lcBIPQxSByGUB8EPydwmYfyj5TopkEcYKhYyy4EBaluUD1+pF12EBAAA
 =
X-Change-ID: 20261022-qcom_ice_pm_enable-3c5d21b99e42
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2OCBTYWx0ZWRfX1lvP9wxiBTDA
 Z4Q5nwjyEhS4fgx/q8yA1KEtdMfmQ2RgrmaVYSBwz+VHY+VNTVzj3jkLZ/oxu2B2Lp70vzXD4vU
 bOkB86hxfhIBRhH5j3Mfk5rOvHWEboRsx1kx1ciZ89qjWnwEUQ7WdByTE3tJHzBzjbJEG/aZOFy
 SaVgiBr6TJ3jfVzhPssod8HLbDHlPqJ4UWiDL1JbO9rVKUndjLfEDjiIpDFDDy9bGgWWKiwl98J
 95StH/mlDCTKeh69lv0CCv2jLb1UmNl4vkWGnLhI3Sci8z5raM/QFLBB9gZbGMPEImBBuw6Oeqb
 qkFB/A5xke0juAKAL3hCcurAXk/ow7j4/gKXjD2/AuQnjKEdg8i9kkUPXsGCeqzRqj822iqubiV
 GfDau8uGAqkOieHsg6u/LheCE4BHQrjT+ybJ5wArUux+0CBkTA0uT8WLfOElNHWI5+9QzlJ/mqo
 1HT0kqh/vLE0TShAiJw==
X-Proofpoint-ORIG-GUID: fI4869swKrfpdof-kgnZO9VyjbS4InjT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2OCBTYWx0ZWRfXzC7ITmwsDNtm
 ZyGpWK5pOKUqUnAd/ARf61WFL6DUP4ZI/YOQl7b/m8Xrn1Rr0ciicPPbsMcZdfXt4TwXEkZUXci
 bv9VFJEH5I0+qzNaQhdaENjreztr8D8=
X-Proofpoint-GUID: fI4869swKrfpdof-kgnZO9VyjbS4InjT
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b22c778 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=1XWaLZrsAAAA:8
 a=QyXUC8HyAAAA:8 a=bLk-5xynAAAA:8 a=InJrZTXqAAAA:8 a=a_smZ_kABI8NK_lPgBgA:9
 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22 a=FO4_E8m0qiDe52t0p3_H:22
 a=zSyb8xVVt2t83sZkrLMb:22 a=WwJ7OKCui7YMbFU4sWpb:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160068

This series fixes ICE initialization sequence where ICE is modeled as a
standalone device and referenced by storage controllers through
qcom,ice.

Currently, ICE driver enables clocks during probe and keeps them
prepared after probe completes. This keeps the ICE clock voted and
hence, any key programming call from blk-crypto succeed even when
storage driver don't have valid ice instance.

Add runtime PM for standalone ICE devices referenced through qcom,ice,
while retaining storage-driven power management for legacy ICE.

The first 5 patches are fixes patches which fix different unwinding
issues in ice, sdhci-msm and ufs-qcom drivers. Rest 2 patches are
enabling runtime PM support for legacy and standalone ICE.

=====================
Merge strategy
=====================
First 5 patches can go independently without waiting for ice driver
runtime PM changes(6/7 and 7/7) via respective trees.

Validation:
- Standard and wrapped keys
- Hibernation sequence

Tested on shikra-evk, kodiak rb3-gen2 and sm8750-mtp.

Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
Changes in v4:
- Rebase to latest tag next-20261216
- Collect R-b tags for patch 1 and 2,
- Add 2 new fixes for MMC and UFS qcom driver.
- Introduce legacy vs standalone distinction along-with runtime PM
  change.
- Address CONFIG_PM=y/n both scenarios for legacy and standalone ice.
- Link to v3: https://patch.msgid.link/20261203-qcom_ice_pm_enable-v3-0-86f79ce468b5@oss.qualcomm.com

Changes in v3:
- Rebase to latest tag next-20261201
- Add 3 new fixes in this series.
- Link ice PM to storage consumer.
- Drop exported ice suspend/resume APIs from storage and ice driver.
- Link to v2: https://patch.msgid.link/20261112-qcom_ice_pm_enable-v2-0-177e454d6f22@oss.qualcomm.com

Changes in v2:
- Drop patch 3/3 and post separately once 1/2 and 2/2 are merged.
- Tag stable kernel for storage fixes.
- Link to v1: https://patch.msgid.link/20261022-qcom_ice_pm_enable-v1-0-f7a84086c651@oss.qualcomm.com

To: Abel Vesa <abelvesa@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Manivannan Sadhasivam <mani@kernel.org>
To: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
To: Harshal Dev <harshal.dev@oss.qualcomm.com>
To: Eric Biggers <ebiggers@google.com>
To: "Martin K. Petersen" <mkp@kernel.org>
To: Bartosz Golaszewski <brgl@kernel.org>
To: Ulf Hansson <ulfh@kernel.org>
To: Adrian Hunter <adrian.hunter@intel.com>
To: Satya Tangirala <satyat@google.com>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>
To: Avri Altman <avri.altman@sandisk.com>
To: Anjana Hari <anjana.hari@oss.qualcomm.com>
To: Shazad Hussain <shazad.hussain@oss.qualcomm.com>
To: Ram Kumar Dwivedi <ram.dwivedi@oss.qualcomm.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-crypto@vger.kernel.org
Cc: linux-mmc@vger.kernel.org
Cc: linux-scsi@vger.kernel.org

---
Kuldeep Singh (7):
      soc: qcom: ice: Fix clock unwind behaviour
      soc: qcom: ice: Wait for HWKM BIST to complete
      soc: qcom: ice: Fix error path on resume failures
      mmc: sdhci-msm: Unwind resources when ICE resume fails
      scsi: ufs: qcom: Unwind resources when ICE resume fails
      soc: qcom: ice: Distinguish legacy and standalone ICE instances
      soc: qcom: ice: Add runtime PM support

 drivers/mmc/host/sdhci-msm.c |  11 ++-
 drivers/soc/qcom/ice.c       | 160 ++++++++++++++++++++++++++++++++++++-------
 drivers/ufs/host/ufs-qcom.c  |  12 +++-
 3 files changed, 154 insertions(+), 29 deletions(-)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261022-qcom_ice_pm_enable-3c5d21b99e42

Best regards,
--  
Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>

