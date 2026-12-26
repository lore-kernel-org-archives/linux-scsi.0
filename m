Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798265394;
	b=Zyl6gQ+aKfRa+HI4i4OM5T9LuxSXO6aDq6nhzNUuxxEEtyF02IbNoa99MzWUR+C8Me7P
	 hlKH3qordQ8RAkHvavGBPGe8FtbskTi0/sq6aiwVXz4bt/bAF51ZM3WVicTUpUYTG8hHZ
	 mo5i3IzDQPYodDIg+3d0IxhiVfIXY/NJV7BVJ7U7FhkgKl1sGf91xlehOAMpzXrDNPNBd
	 AJ1HD4tce+RbHTqlwnp18uSf6HhCzRDG/aORfF0oU4IOC2MoNhdhOVOG1UNnSyTD/NXqR
	 SATvHdUJFzMPZU9xZCa6L+4qlECg5auFTyGG2mz8KHyTSu81xUq3r2GtdHkb7st+HEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798265394;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=d0ebNYI1S+I58V2Ll1HWpdGZM+5fOW8Lu1PBCGntosM=;
	b=PTmR7uNw6agSzyRIbb/HQ4CowflsLwOFOZpnq3elMFfa6NLGovAOF/aXy6JR8RtZWl7y
	 d+4IOYswjwpUq+W8P9F/JUBQ7o7Ed+mjjfhuckQimMg0B8D1w/o0cmo1LdYnJmYLBFYqK
	 ZpF/aYHXckLfjQ7nB8QbxEi8JHfyNMRM4Gp5t+D7RGGO4IauFrull9k9u2WinGpg9U9nG
	 zWboePFICOsphuVAcK0UP6klWtk0R0RsHMSqgN/2qHtteJ+N11ODCVmUmmz4l0BVviVdb
	 YHviaXnp1ghmPx/5D+snzBlRhYo0YwGC3CrH05h7W6Z0OZhhdzBid2HA2Wo37a4yCHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TIN1+OpU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cjMRBPko;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86311606A31F
	for <linux-scsi@vger.kernel.org>; Sat, 26 Dec 2026 06:09:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86311606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TIN1+OpU;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cjMRBPko
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQ3c2Yc1372281
	for <linux-scsi@vger.kernel.org>; Sat, 26 Dec 2026 06:09:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=d0ebNYI1S+I58V2Ll1HWpdGZM+5fOW8Lu1P
	BCGntosM=; b=TIN1+OpU0mifo32F2oulIfNL5Uip6/1LTG4tQr3o08Kp3JOt9US
	lpwnZ5SN1RKEwSQ9JuLCxs2mXYFO78MJno2KrcANCtIXpLnB0icuKTZqogl85VaS
	cXp98xVRAqPS7lkjvLoUGr+Dp1AObOX/xhoJKQjCPnUv/tCgr9J1V/lBKZgOBgSn
	s5X2QaCTJPMpG/o8v8Xlwnap1WvVrOLShn5p0LSyWLwWIilGHFhi4HlhWZhfiV7m
	zEYhcqwokayi6qUDkXQj4TXScl1FgpbD+6vSH6pNZo/qyGAWfangtUNaiT/t4Myh
	830UmXztHAB3ChixuCIBV48QEAxqkGaFFiw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4wh0829-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-scsi@vger.kernel.org>; Sat, 26 Dec 2026 06:09:52 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b933ce3f96so3417456a91.0
        for <linux-scsi@vger.kernel.org>; Fri, 25 Dec 2026 22:09:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798265391; x=1798870191; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=d0ebNYI1S+I58V2Ll1HWpdGZM+5fOW8Lu1PBCGntosM=;
        b=cjMRBPkoLCud2CNKPaSkQk2LTlmNlXWslarI0hU/AWk+d9Kowr3p9hDkVG8G1s448F
         ui6sOn1JzWd4524QyC3zTm2Hdum6foAPdp+TfWTN+Vqpu6bqxM2jP3Uhaup4UUXJDfLJ
         NxtOgVStDus8XGqf67J8fVmujW4ESfbrXGxoX13ae6pLbLP4GOp7srgMF3ul9DCNMU//
         22WBOEYIYQTCcheazSXECGXTxGxo1gXWk8lCqs0jT4as4QOn3913xZT691j9ykMsGH4a
         Tz0r3zS4eRgQQDzkNu8NeNya47wjQ3UEZkOXMV7LsS7PuvkMCjOEgpe/9P2wNs+7VaBc
         O4Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798265391; x=1798870191;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d0ebNYI1S+I58V2Ll1HWpdGZM+5fOW8Lu1PBCGntosM=;
        b=V2fx8HsPrTRJDNyKV5yUZvL0OW9wTsFthzOQSLTKTrsj0wTqgrERfJNgYkUG/2/enH
         z9hPFVJtzt/Ulbqfnnv+tE0yVz38cA2Hjz9fr91vghX81zC///z6o3pn8m9dn8mBbO3O
         9dLTEloU5vbAo5zo2FX5fonbfFr98FcMUkmwL+jvxlolO2Ln7AwEmYn09vWsFokaANFK
         66uHmqUs+0XhbtEanFbBjFfTwAeRNsrpnddGC+jYCr1CRHVLNz4SwQUvzq4o7kmiOFCn
         AC4JSC5+epBkW1lMKJnf6jp55aeP4eFI5NC0rxfhve0/tUlJCLn1awMyESzRBuaLqm1R
         gJWg==
X-Forwarded-Encrypted: i=1; AL+hErEks8fLJa/DdG/rGxPDtQ3T8FilsIGLubpKIGUVIhwEumDPQTg3ZO0VKivmFPBucDFhNBBXIDtXyTX+@vger.kernel.org
X-Gm-Message-State: AB4q+uGxfSlCxcuSp/26nKb3DwvEbS7IED8eQzzqz94X87g5TmsAc9Hx
	NEBU3fhLP56i4X3iDYYEvBtat65c2gFsmFFc6nQQXqGsHuM0h6qGD4mOlb7YnuNTvgVSIHrvn7U
	UOp6E9ShPxNj4Tb3JYnZO0VpX7PLZUEy94Iek5sl+ikjkKFbXePIrTFGDLv0ZicqT
X-Gm-Gg: AZFdTZdYsru2Z0f0ELj+fVKXZr1MQZ+SzcaO2fj+0qsfz7CS/TsHtKb8WVZ2dUsMrs/
	OeLLHre06UXsEj2KMDyFGyGMyX12I98FzoKHzrERuGxRwedOAKzH72nCS8wmw2a+NYlZZ0y9+tx
	MLYlsL79XBGC/ir1rU4V3aCbxLps9BVxwOs0jvyxzaX1n4UR4hd2I3yJhlv+aC7twA4UHynTRl/
	r3OZZyghP92lEgdOrfylLCwiHNYgzvYaE1NsGo1vRuxPoDNs5DZ/2cjB88DXrYm27ujDMC/8xB5
	rR1XqeKxe0ouRzIAtL2wAj0rNLOEGIz46JBqimVXp/ke+L3p9fRAvUJPx8HiKsUhhK91HINLZCV
	VsshrEUFBOZ1Ry2fMnHviBFMzmSFeArucT2jeO/u+2bMXEfCSQ0Fu5RPp26weOFlUlYoauSTwim
	eGdNl99D4JT6Oh1Xa2CAuE2XRrcdQ3ppoi49S/Zn8IHNs=
X-Received: by 2002:a17:90b:2812:b0:3b9:b78b:d10b with SMTP id 98e67ed59e1d1-3bbbadf383fmr11138330a91.0.1798265391392;
        Fri, 25 Dec 2026 22:09:51 -0800 (PST)
X-Received: by 2002:a17:90b:2812:b0:3b9:b78b:d10b with SMTP id 98e67ed59e1d1-3bbbadf383fmr11138317a91.0.1798265390749;
        Fri, 25 Dec 2026 22:09:50 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc0099250bsm12927693a91.2.2026.12.25.22.09.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 22:09:49 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: "Martin K . Petersen" <mkp@kernel.org>
Cc: "James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
        Nayeon Kim <nayeoni.kim@samsung.com>, Bean Huo <beanhuo@micron.com>,
        linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH] scsi: core: Include scsi_proto.h in scsi_dbg.h
Date: Sat, 26 Dec 2026 14:09:40 +0800
Message-ID: <20261226060940.1490945-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDAyNCBTYWx0ZWRfX3wU7KlYQ5ech
 9MHKyOsXPsm3vvrwvbOm+FP7urkoo3mfqoJRG1DdKQBtsHtwr+h2m5yotMrNOMo2msr9HX7noj5
 obCQM8oApi9hpcQjEzFeG1B/TYS/MC7Vev4BhXt1UlsHhfHcarxWEze6Sk8T3U+vXwKkzMP/1Bn
 zjDw/8gwfJHJXQmUX70BMOMjt3SlIn0vxZF1gZeVp+AQyqy6cbgDUD/04u1HMDcu3n3FX8XnuWt
 C0/4oFIW9m6ld+oNIdv9Tmh5kz2xdUX1ym77RqhLn5PIe9Vrx/X3gTtYlmtnPmFLjx94MH9BPCS
 7vqR2xpnanTocZwyoRZ+en710ruAwigNpsn+lqcomy0TT39n3aL6GVmhPRZvHxqyxsBnxtQuJPF
 ClFceTDr3K7NKe0djXcpbk5h7KBpZ2w+jeRDtr7HZbiFAplEtrBViOLP19BCBcMQ8c94wsSNHbb
 u0BWwCPYkBa0tUIVoog==
X-Proofpoint-ORIG-GUID: BRMXLtT8D6o4CYHreN7Xya81ro15D1E0
X-Authority-Analysis: v=2.4 cv=dJkzC+Zb c=1 sm=1 tr=0 ts=6b2f5a30 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=zJU7c2DFRYlowFXkvxkA:9 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDAyNCBTYWx0ZWRfX2n8bkHGN1wHr
 arvPCMFNLyZkww+1saRtLliGfeg8jenmFPiFCTf9mg/3KZlxEROc/YHp5g+Tv9Oc7SaJoOsJBg1
 r7vyB6P1suhKrEbnJO5GIxsS3kHiLmo=
X-Proofpoint-GUID: BRMXLtT8D6o4CYHreN7Xya81ro15D1E0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 clxscore=1011 spamscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260024

When CONFIG_SCSI_CONSTANTS is disabled, scsi_dbg.h provides an inline
scsi_opcode_sa_name() that uses opcodes such as VARIABLE_LENGTH_CMD and
MAINTENANCE_IN, but the header does not include <scsi/scsi_proto.h>,
which defines them. Its users have so far included that header first.

drivers/ufs/core/ufs-rpmb.c now includes scsi_dbg.h before any other
SCSI header, so the build fails with CONFIG_SCSI_CONSTANTS=n:

  ./include/scsi/scsi_dbg.h:34:14: error: 'VARIABLE_LENGTH_CMD' undeclared (first use in this function)

Include <scsi/scsi_proto.h> in scsi_dbg.h.

Fixes: 8bcfd8f64734 ("scsi: ufs: rpmb: Return -EIO instead of SCSI result on failure")
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 include/scsi/scsi_dbg.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/include/scsi/scsi_dbg.h b/include/scsi/scsi_dbg.h
index f21a5e3caca9..8ff47b636820 100644
--- a/include/scsi/scsi_dbg.h
+++ b/include/scsi/scsi_dbg.h
@@ -2,6 +2,8 @@
 #ifndef _SCSI_SCSI_DBG_H
 #define _SCSI_SCSI_DBG_H
 
+#include <scsi/scsi_proto.h>
+
 struct scsi_cmnd;
 struct scsi_device;
 struct scsi_sense_hdr;
-- 
2.47.3

