Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204820;
	b=opq4BaG746HUera8J8eG1dKK/I3xvw+I/Xk2Aad7F+aLokw3cqsCrY/XVIPpshgzM7ip
	 xEK27RdyTjlpwGS5kfyLJGPWZaSV8kOq5XxPUzHuiixErdpN8TOpS2fIwQitID8vMsDox
	 mXm1T/Eqpic9TCxTQpSRc8VGuCq5ufeMAVwQdgCHNgMl9wxOoxqRq1QFEJ8RnCfbxznC7
	 6TRMtIW2uQOqJh18hjTiDy27qcBRR/Eq/eZmqtt4bMo6rFWnc00VwvKdDXBCSijnOi7FV
	 24NdKjojbWOUjUE4dxBxf3ZyvsybrAkucAqoQuKpFAB0A14ezRqjq5bAq6L3llZ9GkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204820;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EF05Mu2ORQSz7bIPjnBt/mS/3azpagH+IAMI/oNukwo=;
	b=boAXQtGP3aYzAWtxr41i/IMqgiyp7zqY1kUMTZRv136lFts2WJmUNNaF9IpK39Uhe1bT
	 VeawmD+u026kM2XZ4N9VifYjM4LCW9TB4+9qHzXMobX/3TwiW53Q7Q34TbchmaVdT0kIh
	 FcrQYKXa7SH+sqc61K+/7xZbul63e9deIjx38VrKtSpBKMvdUnZW4XhnRxVAyWMmEFmLY
	 R6ZoQl/VyycmDUTbpcPhRFzAR1IdlFjxSFWzB7nahLEb1u/ljb0olBpIt1z/yWwhOLNyn
	 t7Uom9v8GQ025NLrWkrqLqZVgasejMB9ChOXSv6+nB5mzTE78PCIjA8d81v687T1lEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gLCmaM0R;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JSGN2fET;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41710606A31A
	for <linux-scsi@vger.kernel.org>; Wed,  2 Dec 2026 09:47:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41710606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gLCmaM0R;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JSGN2fET
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pGPa3829945
	for <linux-scsi@vger.kernel.org>; Wed, 2 Dec 2026 09:46:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=EF05Mu2ORQS
	z7bIPjnBt/mS/3azpagH+IAMI/oNukwo=; b=gLCmaM0RMS7049m+QdU1Q0d2q/0
	Rn/BBrXBLmA4XcFHg3xnQ6JB7lPvXc3eZYKllFrSs2RUmfEVBM+xJ6R9T8N7cWIF
	2JWpzusbEFpRF0uU/ySo3lMzoE7uUMaM2/f17u2j3b7cRmQYcm3e1/tqKAtHhHhP
	YTy811Fy9kX6rcgFK+hUdrfbdi2UARjYolxOAwVdFFl9Axyw9McPSPzVZpnjJYeO
	PYDmN9CXDW2BzzVMGVPVwqK0winP0DRWxolBb57KLzWErBCZDyBh/gr1LHylWRjn
	qHUiyrq7e0YhKeNOCUEI5T07QA/obShm9jWCLH7KKtDc1SmjWFnFTfTriEQ==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m9jv3c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-scsi@vger.kernel.org>; Wed, 02 Dec 2026 09:46:59 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8b852fdd55aso5424638b3a.0
        for <linux-scsi@vger.kernel.org>; Wed, 02 Dec 2026 01:46:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796204818; x=1796809618; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EF05Mu2ORQSz7bIPjnBt/mS/3azpagH+IAMI/oNukwo=;
        b=JSGN2fETDFqrEf9HAmHJp6n7aIwJPsjrIe8lVKmW+i60UscsSS3aYuFAnQcoLTMZCF
         HKrhSNWOB6lJivV6DqnFjll1bEzmBmLS3Qd6z48icrcxEVb68cTfLCu6uD4ahaJQ4LQS
         axlnuou9UdcEPv+cdE1Sx4QGtf+rF9JnxWyxrd0OwYcp3+NtQ1YmgIB2bMt50w6UoKQ9
         vJi2CPb/SCPrdsfmdheTUFVBBLaUAHwpRS3IF3DdBPqSvZUuKSitQPZsGV+kN9DCoNtO
         259XYNUTzaH/r76Bi2/sUILW3CkQliEK5SWELphg2FIu9NSSnOCyOUBJKUlxGsZIINYm
         tApw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204818; x=1796809618;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EF05Mu2ORQSz7bIPjnBt/mS/3azpagH+IAMI/oNukwo=;
        b=ikHkEXe0+qf7R+zDFTKu2sXigDCoFIEGz8TRWFM/pD2zl3rRotdUDFOLPuN/PZCP1x
         C0kneCkT67wEEE1TmqOfnCKoPvh12VodMa60hSMh4xj/VKxM7+Il460Id4kU+e6fa8qS
         KdrEKcnPtFuWXGuapE6yEAzfHyQonUt/zV6U0nvORwUk/RBj1uA39fztbORkt/4PGd+E
         EfzokfbP7adq7lED1vFiO+zdiyLF9E6DyfiHt+xKM5oWNocM+z7uY7H7F+vfFRRw7uZ0
         lwwBuyYJPfFJbZ7Zn4qAzO0+M8Xtx0k8gQFCp4nXL8vu1LU6B8ywsryGWqcXC/hERaLP
         x8Ng==
X-Forwarded-Encrypted: i=1; AL+hErEYzjemVnLZFfBFBRcMOMy9YC+/sLNXw1D292+lZC4c/4bUtVopd5handD1E04Q8kHGaIcCuEHRXZuF@vger.kernel.org
X-Gm-Message-State: APuU4Z8tazHIBjMNHKBi9+AWmQ6fsTUjgD1NSyL2RfR9/Je7CQAjhzoZ
	ZKjQQ6DHtYU2loXPrCHUdSYiol+01QFvKOW1youzYKDmj8s9/tE/SuyfYtPmrHxzFv3mz4KfLVW
	31orvfyt1PwYtunH58TYlj4caJkjcDE3VzHpl7PEGLya2fbUi8hFPzGbiUluvfG8i
X-Gm-Gg: AZFdTZddkHUmRyUKBS80S+N47NnZuLvJQTUDTvbTw+kkI3w1LpmQJ3lX6xD9cRhZe1v
	jsV7QhyK5fDlfPq3F23sG+QvjL3jDg4KCNdg9werko/XyViRru2z+wvbmRhJqE05whkNTU2N88z
	/LfCwv+XF+hDwXNCw+Vahg2WpVIXa2aya0w44JQbl3Y8qFCudo5JGGPVlWGRrhzdDskgCqunyGM
	RUKyWL1YBSYIREVyH46Lhl/ramFvZCMrs0TS+OdM7s4xAZn08qkVS3/67eqtfHWUkvZkntW7J6J
	QiqtJT59+UXgeRJJpgVKCTDeR99xN8qAZCcNnENE36r4dMhaUA0svzGGpwEMvsKvZiylbGr9EPr
	IS3SqhHaI92qjVGDFnhRj0tTLhQiSOl8Z+y8DBXIxexuLN2tB0IN0cW+ACYFKUobWIS3fWC4wop
	/Y3w==
X-Received: by 2002:a05:6a00:f86:b0:89e:9084:b02c with SMTP id d2e1a72fcca58-8c87d02544fmr37035694b3a.48.1796204818022;
        Wed, 02 Dec 2026 01:46:58 -0800 (PST)
X-Received: by 2002:a05:6a00:f86:b0:89e:9084:b02c with SMTP id d2e1a72fcca58-8c87d02544fmr37035676b3a.48.1796204817547;
        Wed, 02 Dec 2026 01:46:57 -0800 (PST)
Received: from hu-mapa-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077a058sm21602052b3a.8.2026.12.02.01.46.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:46:57 -0800 (PST)
From: Manish Pandey <manish.pandey@oss.qualcomm.com>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        "Martin K. Petersen" <mkp@kernel.org>
Cc: Alim Akhtar <alim.akhtar@samsung.com>,
        Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>,
        Stanley Jhu <stanleyjhu@google.com>, linux-scsi@vger.kernel.org,
        quic_nitirawa@quicinc.com
Subject: [PATCH 1/1] scsi: ufs: core: Apply PM QoS vote whenever the UFS clocks are on
Date: Wed,  2 Dec 2026 15:16:49 +0530
Message-Id: <20261202094649.1287449-2-manish.pandey@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202094649.1287449-1-manish.pandey@oss.qualcomm.com>
References: <20261202094649.1287449-1-manish.pandey@oss.qualcomm.com>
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
X-Proofpoint-GUID: 3miPA-aRlkIa7knqpNhH_eXl95CM8ZlI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOCBTYWx0ZWRfX/j75RUsYIRes
 06TVYDn3/vALBdDYvPinbBdqin9LzvSQhIID2eFoPgAsf7xuu4JG1Iy2Ciuot8/1mGRot6TFwbx
 Oe1gOUM5nRTjSdQMZODK6uEz9Drzof4=
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b0fe913 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=YO-xJHtsGtAKF_-WzcUA:9 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: 3miPA-aRlkIa7knqpNhH_eXl95CM8ZlI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOCBTYWx0ZWRfXww+6+gVW1nxD
 GRywojpCQEswQTiIGnFqddXiZM2p29Lq2d9OvWy+FIbGgLjFjt6bn4gXRH2dPqj2cSxdQ6S39pY
 HtOPEAyS4y3HLscf5PSLHADyYFQAXEOri9DPyu+9kP+OvEPWVHE1JdETfTwMeufiTT/RAUxzWb8
 gevJkr9eol1NjLqkMGeOmNSJzuZqi/yHGu3cdddc4PoWVzyhzfgX1K1lrABRo+DVzBSqjb/e8LI
 NBnkBKsU5sNnXM1tbtCsAa7FmKBw3UbZoBUSPIAPwAiASZrJheuAJPBwUvG09rWVhoAV1Aoa5In
 xBjY8zYT4oKLPO4eXss9km2uArt071WBYpdQsau6Uo0q0BEG5LD541ot4S2A7o0Z/RPNeVnRIso
 kuqPlZIHp302lBo3i5Z+Klh3NZN+Tmd+WHsHWsnyBb6CxqA6y+ITVl8tdCja6c5ddTAtgFhdE7U
 5UeumCTxeFac712EWsg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0
 malwarescore=0 priorityscore=1501 suspectscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020038

ufshcd_setup_clocks() applied the PM QoS vote only when clock scaling was
not supported, relying on ufshcd_scale_clks() otherwise. But that only
updates the vote while scaling up or down, so on clock-scaling capable
controllers the vote is not held across the whole time the controller is
active.

Without the vote, the CPUs can enter deep idle while a request (e.g. a
Query request) is still outstanding, delaying the completion interrupt and
causing command timeouts.

Drop the ufshcd_is_clkscaling_supported() check so the PM QoS vote is
applied whenever the clocks are on and released when they are gated off,
regardless of clock scaling support.

Signed-off-by: Manish Pandey <manish.pandey@oss.qualcomm.com>
---
 drivers/ufs/core/ufshcd.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index 00a7637a1487..f08bc129692f 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -9964,8 +9964,8 @@ static int ufshcd_setup_clocks(struct ufs_hba *hba, bool on)
 	if (ret)
 		return ret;
 
-	if (!ufshcd_is_clkscaling_supported(hba))
-		ufshcd_pm_qos_update(hba, on);
+	/* Hold the PM QoS vote while the controller is active to keep CPUs out of deep idle. */
+	ufshcd_pm_qos_update(hba, on);
 out:
 	if (ret) {
 		list_for_each_entry(clki, head, list) {
-- 
2.34.1

