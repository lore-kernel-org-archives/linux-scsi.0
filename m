Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409804;
	b=GoHmx/wO+PkeQV3Sxh0Z+bjukfqzl3BuxDlw2IN7VF01XWLsLr21a3g8Mbbht41uQgko
	 IdPTvM4CXeyN8q7mbXOz6RfUJ3YIUINP/WU+TXH4DEQld5qN8XEJ1oIsTc+TXwO3x2aZA
	 H5CaIdHz2yHi2fHUv7wsRAtlFUc4H6vrI6xjIDQwv+bXF1sSBo/Jq1hEuPIfWSxVCgQX9
	 YIOZMufCD5d40IT/eME/EDHmlhVbfDbfzut+C/OUdWoz3G1V9chGHwElWU+kq6V8JAIYa
	 QgR6NUXS3aHJAibfFXkl5oyMuk3i5ewPvR5U3PC2zFjk2URjJkn7LwwHDytQzkJ4+XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a9Cv8Yc/4sBBUXkOOdjP4bVE+Zh5UgQNETojJSnMCRc=;
	b=txSYTnm5HGC/sr0KUMTfcohPVykpQrlCOV0Pvw8w1TQWOu6W24rHghA10thZNVBFjXcR
	 ZEbcQkZEMYkicxc76UEvZVZKrGni/gSz7E5rm5clY51njDhmRVFl/ayqk/m3Pa5UWVhVY
	 JD3nvUjQVE7Nc7wjDfVFhuQFoMeVqpb8FPIa6pAyrbGjRH3wCyFQIWygNLgA9JWp4VOdE
	 jwrzAQUj7zoykpCvPzwocCk4yEDnIP57edlP9SrX+1IrH2mbCTC+xvMelNLyRNRanq6HD
	 Xj3u8oWWW/oVS2ltTQykDGfQszpXj64wjndTiDvgLBPcK5ijeUKFVTLLrfYv1wxgdKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=uDA70b5+;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDA13606A332
	for <linux-scsi@vger.kernel.org>; Fri,  4 Dec 2026 18:43:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDA13606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=uDA70b5+
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-5365f9a04c5so16480941cf.1
        for <linux-scsi@vger.kernel.org>; Fri, 04 Dec 2026 10:43:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796409803; x=1797014603; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a9Cv8Yc/4sBBUXkOOdjP4bVE+Zh5UgQNETojJSnMCRc=;
        b=uDA70b5+UddRj2Y3ELlajeVHKEq7qFUPd717nmN3B5az5vx3YxRlsuS4Lxx33nIVd7
         7rAQCPNBSKb5qT/1BSX2d/48xn7opFOAZzX2KnjM1MTY4RM7zAJobs2B1e7El2D//nXR
         H0l8Kqt4DDszLQyyiL3zzRisc7sv0fnwYp4Epoz01vmXRkSE2N2Iojzbq128UdxmMbLi
         d1RrnUgAm3FRKbtmhZPfQ8sXREN1FlxSg3yoBLRCrXsirGPeudf+4hpDfTggZ2jJdKJe
         1A/KUgD2zo/JV/XgbM7HRwmcTlzoO892RQuaxpwlrUC4JV/g+H6gk8ekz+2FhXnUOyXM
         XGKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409803; x=1797014603;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a9Cv8Yc/4sBBUXkOOdjP4bVE+Zh5UgQNETojJSnMCRc=;
        b=gu1lqBG0Op/jod6WsHDGYY1yeBdLryCtpXICPMSykM3NKV1WsZQ/vAFpbdOjNtL8B+
         cn2KleU84j0z8kubaf7k2TLL5eionaqIk4agDUvSrf8MvD+PhB0N+hepbI+MJbfzzWxR
         MxUOlmdgHCzSWORUgyCBMrx/OM2c2HJTrQLOR0TCf0ae8aQL/UixOiXKhIWwT8qz7Zqy
         CBDgO0GKz2L+5sWwelU5sjH2cKZMcef9Uy869HWB1iiFOODjI4WPD4G0ECcDt0iRhbom
         8Mi3sSpbxYtGi00pbU75h5saiIpIIAM4PHd/VSHvUPkDIrr6GPARkKyijwx6K2SLlT5y
         WS8w==
X-Forwarded-Encrypted: i=1; AL+hErHHlSBkJ+GXfz40c9Qf8HdKXmHqYIgfg4CqsDRx0DvT17PK7YlrAET3LhOMOtidi0emfZBSHo3Xo2te@vger.kernel.org
X-Gm-Message-State: APuU4Z8xHUK05nECL8Z8IMWXpowWq5GhZ9QzkkcfUj8tHBhTnLRLK0lD
	N4K6Ot1L5bnqemUZl+kjRt1TrTr4Zvyo0vyEqR9IWPnJU3VgCkxE2SnYCuE3tZqe6Yo=
X-Gm-Gg: AZFdTZfDjmPb2fZGhs293mu/jJqmD6Twm7OHtDL/n9V6SB23YdjstvCQ9ETn/pitLBF
	dOrSIXFwhY402+t6CvzS4qHZWzf+m4eDDfbyfgLGLWcvlVL87uwA/tbEakJ+3Bug8d4XjT6n8eH
	NBUMBXz7fGAX4+b6+qFcrKQ+255wHo+nsNKPkOmQ0qJnSpRwl9hC8juHXlJfm2Z6+LG26Ucg6nx
	nvX35Xvmddot13SS4dsS2v0K6mjhm4b3CmYs3mIW/txE7CHtGHw0ZmgqIDW4XWuxXnqsayT+tMW
	kUcrxRaf/WHn5z3j2dRyChe0VqYHdCvtxY5fGSVoagAFHws3hO/4G5YSQMSYmlhRCx+nrLu87X6
	qQ2JrfsBKERU/QXdf2ZTbBeQMpgIY+apSNMOkooEGtKsDKfc3GOGNBtYGCisfNnkDR3MXybKFip
	6rhU3UqwEp2ZvstBUkqNanI0s9vkUObx35IImuvJvLL21hAUk7KvXLx7FC8VrxGlM+28cPSx25R
	/Zb6PjMGEuEjrnE7dtLnoJju93Dy/uLE5uNy15KmeDLyC41qZcY3VuNlAw9611arbAxfiz9ET6f
	WQbqfTZvKTXtADnjdsEEPbZ2i75ClNQyHZlRNgQrMp3xVnK9HVlcP74Nr3duIQvkt0HS4NBInCM
	=
X-Received: by 2002:a05:622a:3d0:b0:535:2314:6280 with SMTP id d75a77b69052e-55e3897712fmr48918651cf.17.1796409802722;
        Fri, 04 Dec 2026 10:43:22 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:62:766c:1c4a:276e])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e3662391dsm26838331cf.4.2026.12.04.10.43.22
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 10:43:22 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	Ziheng Wei <zihengw03@163.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH v4 scsi-fixes 2/3] scsi: target: iscsi: Check Data and R2T SNACK ranges without wrap
Date: Fri,  4 Dec 2026 13:43:19 -0500
Message-ID: <20261204184320.71059-3-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204184320.71059-1-bugs@stellman-greene.com>
References: <20261204184320.71059-1-bugs@stellman-greene.com>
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

From: Andrew Stellman <astellman@stellman-greene.com>

In iscsit_handle_recovery_datain() and iscsit_handle_r2t_snack(),
BegRun + RunLength wraps in u32, letting a huge range pass the check
against the last DataSN or R2TSN sent. Check the sum in u64 and close
the connection on an invalid range.

The issue was found by Claude Opus 5.5, Claude Sonnet 5.5 and Claude
Haiku 5.5 running Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix and this changelog were drafted with OpenAI GPT-6 (Codex) and
reviewed by me.

Fixes: e48354ce078c ("iscsi-target: Add iSCSI fabric support for target v4.1")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v4: Use the connection-close path from 1/3.
v3: https://lore.kernel.org/r/20261204054748.45560-3-bugs@stellman-greene.com
v2: https://lore.kernel.org/r/20261202165734.51018-3-bugs@stellman-greene.com
v1: https://lore.kernel.org/r/20261130062812.56660-3-bugs@stellman-greene.com

Tested on Linux 7.4-rc5 plus the two prerequisites in arm64 QEMU with
KASAN and ERL=1: before this change a wrapping Data SNACK got Data-In
and a wrapping R2T SNACK got no reply; with it, both closed the
connection, the R2T case after a Reject with reason 0x09.
A reproducer is available on request.

 drivers/target/iscsi/iscsi_target_erl1.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/target/iscsi/iscsi_target_erl1.c b/drivers/target/iscsi/iscsi_target_erl1.c
index 20eef05400e6..5d59f409b225 100644
--- a/drivers/target/iscsi/iscsi_target_erl1.c
+++ b/drivers/target/iscsi/iscsi_target_erl1.c
@@ -134,7 +134,7 @@ static int iscsit_handle_r2t_snack(
 	}
 
 	if (runlength) {
-		if ((begrun + runlength) > cmd->r2t_sn) {
+		if ((u64)begrun + runlength > cmd->r2t_sn) {
 			pr_err("Command ITT: 0x%08x received R2T SNACK"
 			" with BegRun: 0x%08x, RunLength: 0x%08x, exceeds"
 			" current R2TSN: 0x%08x, protocol error.\n",
@@ -407,7 +407,7 @@ static int iscsit_handle_recovery_datain(
 	 * Make sure BegRun and RunLength in the Data SNACK are sane.
 	 * Note: (cmd->data_sn - 1) will carry the maximum DataSN sent.
 	 */
-	if ((begrun + runlength) > (cmd->data_sn - 1)) {
+	if ((u64)begrun + runlength > (cmd->data_sn - 1)) {
 		pr_err("Initiator requesting BegRun: 0x%08x, RunLength"
 			": 0x%08x greater than maximum DataSN: 0x%08x.\n",
 				begrun, runlength, (cmd->data_sn - 1));
