Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798341216;
	b=DV7mlhGlAE8jfsemLU7XYzprIRQOiFzLg8qNJl+oP6B/o9JeSSIbquGq6938iJwS4O+h
	 k94aMHfLJJWNIxv6qUhmwpK7kg90LYMiK6T+N+g0hfujpUFskkZmcOtigHj3/vSYElsNl
	 j0lga1msUOzDFg/Rv3tH7RQ5fW+t1I+g16rv3D8n5KGWh8iUw9RXKQ0olM15gwFmkZqFB
	 rbJ/4c3SZ/+AR7YGiT3x3yWUHlmpBNM6zPF2MKWoQyMqAe5MXEeVHOowBMXneV2heRhGD
	 oLqeQ+X3qb78k7YAqhnmafVKpwOnZ9KMKPAabRztrFAqhcPfcF3xpsLdeUSVrW6NaHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798341216;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5lHlrgcmU29Tzpd/Xfu2GTSqDF3aCS5oEBlfbdhecEY=;
	b=eZcIwVMARpNyGF8lf6m1cOvFKQPfvg2Qqi4zv8Ydx0Cg9+5HzWTk+EVphht1fx9XAS87
	 akrt4yEwbTTbIoOXZF+OQ6wYcSpWs6RE9Sej9+pH+m0SabZMioicqZxDwGE8x6tsaRC9b
	 tdUgHBXGBWzJ1hLl3rnrK9irla1cI2vJELxi5Dw0/3rVz9Cmqmmqc5NhG5cL/HRmS4QO1
	 JACoElnmwYe2jSUoouyaxdDAWpT0iOeoN+tmZ405CpXqyOfWMQ05oKhM4LbtPFFWP8Qgp
	 zm90bwcJiTEJ6tRXIRlSYHQqMoEGEtwdmeOCGEYPepYBHBOI37Dn2VwsndDHrqMmEzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I6mOSOch;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jeLlvKEj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71E19606A31A
	for <linux-scsi@vger.kernel.org>; Sun, 27 Dec 2026 03:13:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71E19606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I6mOSOch;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jeLlvKEj
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR0kiw33874582
	for <linux-scsi@vger.kernel.org>; Sun, 27 Dec 2026 03:13:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=5lHlrgcmU29Tzpd/Xfu2GT
	SqDF3aCS5oEBlfbdhecEY=; b=I6mOSOch6g/R8E4hf1COX0PWeFMCNS0VnrMWRO
	i+Aw6WoBP760NPgasZYTxVgNcPGWM7uYuJ7nEz2dhnYlzQBo55zMq+demIv2/eyg
	8rLy3fMlI3vBMY/4qgPV27d6UfDt52lzvSk4Juz1KQZc3c/GPpn5BPb/Vlqi+ySn
	x7ykFKjglKaSHMjZCoMW0N3TFM3oR3ZIdhrMutbbGgRYrrDwjNrb1CG6JdW1YBYS
	2Qc7/YgiUeSruiIYyH0SapmstxM2YwpHZYx4/2tpAyod6rdaxxtY7YvNOtBJXmGo
	R2p16cXUJ4M6I+Mpb+oMdvNbo7J9kNC0GcPcF903sQNFdYOQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4k69v1g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-scsi@vger.kernel.org>; Sun, 27 Dec 2026 03:13:34 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94d50bd21f9so836302085a.1
        for <linux-scsi@vger.kernel.org>; Sat, 26 Dec 2026 19:13:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798341214; x=1798946014; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5lHlrgcmU29Tzpd/Xfu2GTSqDF3aCS5oEBlfbdhecEY=;
        b=jeLlvKEjG05ZFuatk4OdMHaWKrH3/ZMxV4LMhLZeLh8XDRRBk3bo/iU1RiFZGx+BG1
         uL3X+SlnNbbG6DxX2/kZSvuR6Wh5ZgeBf2T7RwmxoyuuHM3CC1YNldwyLi20uMexIZ9Y
         iytGO0d0yGlzEu6iD0rv0huDBr/Er9Zq5UZUfyyID+XV+kTh040JTYqucWWchWrBz29j
         7L8zKZstIHMEef9D81kkoYjPzvj0GQj4VtRJH7E/XOthcI8s9fAJ94lk33fT2XpmF7AF
         uiB8ePkQEcnuZk1TIle/RR7j8/MNhJt9CcRQ7Zh8Akyl7ldCLf5fwqUtVAbiPNAZbQnS
         eHLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798341214; x=1798946014;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=5lHlrgcmU29Tzpd/Xfu2GTSqDF3aCS5oEBlfbdhecEY=;
        b=CJmPKa/uj/viBSGIZCQCpj9vltUiZ/UAFT4ky0I1YxYoR2Hje6OgAAQ6lM+iLc9W/L
         tWZHBQH8KHTRsIvEuGEm3CRi2hz39jsNL1r8SgyVHJdiMxJXeRxpUQT7jL8suhnaiuXf
         qM61PDHO8f19PhRHs0i6Ab9tzQ0wdEDetGq/gAweY7ICkb9V/cVE/4+el2vyuPEpqQer
         cIaoVuYuNktda43sOrJXL7v3Byj0e6ldGtJ+CyhVPI0y7wSjUxA2zhGhe2yQHO+MgaO4
         HXOlgz/XX7vNhbkhBwJuAZrp5O8isDvOugvpY1/jFh+u+Q7zUZSdH05LypN5RpGH9mPP
         cr9g==
X-Forwarded-Encrypted: i=1; AL+hErF9UiydAqXi4oPvyuvN70lCKBIMJvPoFx9dBwL5u/RAm2R55m+whzEdJsQbw292304FTWdwcFo/YtnX@vger.kernel.org
X-Gm-Message-State: AB4q+uHbSxX8Yj8RXFZDDZ0XsafkBfvDjyfLZjdjscS3Pk5pmUvLhyaG
	hYjjIxtDymiLwipK7H7HfX8XyMhw1IrB39LA/EAnvZwAzTAg64A9slYv5AHJxGUStuSV+eKxfn7
	3BcVnW4YkV72Xx/sdW20kQc1NgxKPHGHH4x9925pnl8e0AlJmRu4CdABYuxx61YMR
X-Gm-Gg: AZFdTZcXfqidVvo77dufmZnDjFJxaaTQDAgDW9btd4Bh2w8LSu9gE7YZoFFrECD/GDu
	oU/cYGWCkWx1eYNR+swRuI+7qocleGytZhrW6VwvLO7gBD5Ih83JXi8H4MMo3iN4eEFu6c/tNSd
	PePic88XbfzdMEnWbNJuGahRkqksDMX6Oaf3eDKS0r7V1X20CS89vt4Di/zFjOHBy6vlLC9jB/c
	POBO0Vud50vtomi/scJiHsn94C8lXdeU1A0/wdWF5eLkewDlKJh3HZLbenxdL0LJPxIdPmu6kfV
	P7BGR7YwummF95qZnvCU7MRSWLk+XjmRDZWHStYJyEjHZxh8YwxWgWAL5Qe5ZhrX5rsmtr+jTZM
	jLx+xamPOyn42VzgweLMJwC+PA4UWuGF6bV5wgmsIqoAi7tMoljdj7qTey3upy/8XaYTmeEPbAy
	CCfPXTpROfLKFoyjOXBNWrYg41KDQacIUae5N91e+HBoGQT3eXzKVnVDL682eakpBXfplMIYoz
X-Received: by 2002:a05:620a:2981:b0:952:acbc:c0c4 with SMTP id af79cd13be357-956292640fcmr2785590585a.9.1798341213758;
        Sat, 26 Dec 2026 19:13:33 -0800 (PST)
X-Received: by 2002:a05:620a:2981:b0:952:acbc:c0c4 with SMTP id af79cd13be357-956292640fcmr2785588685a.9.1798341213328;
        Sat, 26 Dec 2026 19:13:33 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c03f7170b8sm43232751fa.38.2026.12.26.19.13.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 19:13:31 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 05:13:25 +0200
Subject: [PATCH] scsi: ufs: core: reset the device and wait before retrying
 link startup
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
Message-Id: <20261227-ufs-link-startup-reset-v1-1-8e5cc57d7483@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAFSCMGsC/yXMQQ6CMBBA0auQWTsJbUhRr2Jc1DLFQVPJTGtMC
 He3wPIt/l9ASZgUrs0CQl9W/qQKc2ogPH0aCXmoBttaZ6ztsETFN6cXavaSy4xCShnPvTMX37k
 Q+wFqPAtF/u3j2/2wlsdEIW83WNc/3n/o1noAAAA=
X-Change-ID: 20261224-ufs-link-startup-reset-87619a46cf7d
To: Alim Akhtar <alim.akhtar@samsung.com>,
        Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>,
        Stanley Jhu <stanleyjhu@google.com>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-scsi@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2526;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=pJw8a3AybazyhGuhEBJghIv2Mt7uvIKpViwaAzK+PP0=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMIJW31/HYuM1+S7Z17JQx7XkaLv65sXiVTVfg
 aZC7KkH4dqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazCCVgAKCRCLPIo+Aiko
 1ZXOB/9db4VwopaVSXygH41LnFFcg91+oPFgrO0X6OQlOqw/b+WU8NbA5G/Q/y+p8wlaPl6buJJ
 VIa4bWn5hYhNb5dYsc6x4siVe5eRN+Drh9oGZ5mJ6yVJWBxnz8R8GnXm48WH0aqZHSlS4hp+OKM
 a1q08dLo8QsCWhW591ghEbBsc+/pR9/WLtf09CdTHCZjBLw3wJD0mSglf39T5j9ijo4aYCOVOkC
 byFI0vdyzeARypxc5lmXXRAURn3OvtWNQ+Gw0GkiUK/lZ1+0MXUFE/fVzIysW1h7ZPZIOab6+MN
 ZCCvgpDk0FHgXwcWWZBE1IwgtuybbfMQw/LNtbaYLJU5zDRc
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: GOd5PTzLQWlHy8zL_CCp1adVtHaiFUys
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAxMSBTYWx0ZWRfX67FEQ5tmfBmv
 28JQSUsy11PbuthcDtju/PuIvwkb2Pa2DExFmEE9TZJhpjbWsjCHmS3kptqQhkbcGt34Us7INLf
 cfFslhWGkgpCHXqGQ9SZIuuDE9bb9DE=
X-Proofpoint-GUID: GOd5PTzLQWlHy8zL_CCp1adVtHaiFUys
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAxMSBTYWx0ZWRfXwpe3H5S7HO48
 jdvT5JRfo/G/gIUNib7IkUTMra8z0PJLtWWwjDBUbEly1puwXp98q6m+pTICMEagnrAbwdcZ4X+
 BFWl9zD9z1ezCY1dtVLhzNcj3hAy2aGiXKyzrSocgJ+J2kPwcDLZj3wi++kQbcr4OFWvlt+CFu2
 j6+2tUQRlB3rWZz7adnLg+3baluixTXelrMSdqliyC3v2lRThMOuvuVivK9rco21AsyQNS3ZCUs
 5Cv2b4joY7zE4CgG0SC/TxDNI4GqcancLwhKEbeDnbtLV95Wa1ulEdtwv/dfXeGEWmBUMcgHSps
 7PRd5gAY8i+F7uaOxfR0LteXmTm4Yn/5/27Eu54nAjIml20c2RVAtDBS60Qobex7OFTKjixW9Ys
 lc46YcHRPG/uzKkZnGGTivwzbO5BZA+g409dNyVYFepuC7bIicOJQ6yetCGPQAERZMBzXZ6yWVK
 NJ2QFvjjPYHYMgnk82g==
X-Authority-Analysis: v=2.4 cv=Nu9E4MdJ c=1 sm=1 tr=0 ts=6b30825e cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=WNSqmTEo22FyrdwiDkgA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0 phishscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612270011

When link startup fails, ufshcd_link_startup() retries it right away
after re-enabling the host controller, without resetting the device. A
device that is busy recovering on its own fails every retry within a
few milliseconds, and the probe fails with -EIO.

This happens on the Qualcomm SM8450 HDK. The bootloader leaves the UFS
link active, and clk_disable_unused() turns off the UFS reference clock
under it. About ten seconds later the device stops responding for about
half a second, and resetting it during that time does not help. A probe
that lands in that interval leaves the system without its root
filesystem.

Reset the device before each retry, and wait 200 ms before doing so,
so that the retries outlast the time the device needs to recover.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/ufs/core/ufshcd.c | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index ff3a2bc49d86..176833fbf7ab 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -5371,6 +5371,8 @@ static int ufshcd_validate_link_params(struct ufs_hba *hba)
 	return 0;
 }
 
+#define UFS_LINK_STARTUP_RETRY_DELAY_MS	200
+
 /**
  * ufshcd_link_startup - Initialize unipro link startup
  * @hba: per adapter instance
@@ -5410,13 +5412,20 @@ static int ufshcd_link_startup(struct ufs_hba *hba)
 		/*
 		 * DME link lost indication is only received when link is up,
 		 * but we can't be sure if the link is up until link startup
-		 * succeeds. So reset the local Uni-Pro and try again.
+		 * succeeds. So reset the device and the local Uni-Pro and try
+		 * again. A device that is still recovering from a link left
+		 * active by the bootloader ignores the reset for a while, so
+		 * spread the retries out.
 		 */
-		if (ret && retries && ufshcd_hba_enable(hba)) {
-			ufshcd_update_evt_hist(hba,
-					       UFS_EVT_LINK_STARTUP_FAIL,
-					       (u32)ret);
-			goto out;
+		if (ret && retries) {
+			msleep(UFS_LINK_STARTUP_RETRY_DELAY_MS);
+			ufshcd_device_reset(hba);
+			if (ufshcd_hba_enable(hba)) {
+				ufshcd_update_evt_hist(hba,
+						       UFS_EVT_LINK_STARTUP_FAIL,
+						       (u32)ret);
+				goto out;
+			}
 		}
 	} while (ret && retries--);
 

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261224-ufs-link-startup-reset-87619a46cf7d

Best regards,
--  
With best wishes
Dmitry

