Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795960386;
	b=gYm7tEPNcvhWR404JwN1qAO80cvpYpYoOCgZjQ9u7+Hf2XS95mJi6PRyi1vWtsumdgoY
	 3Fyr0KbSN9kLA/a7LVWU7sN+ka5Z+Wadx/DlFZm7b5XGgUzevQsJpt8nCTOVyEqYrpJvu
	 TvAUQYafKLCml+ycBRzn57+Amibs9TTVerv3QQD9ovNm4HwbYh3HF2EpBrJCvN/vFsasN
	 vpybrNnAzgMkFlgd/SkcHrP4FIvgu3dULHnsq15hL/n1TlkfM/tNKMEr1mfnfqkc6POjl
	 VsR/wZsCZPeTiFCI8Tw8mFNv7C/ln2fz3wgTNy5iEIc8y/lngG0mfvLgSav1uQnozfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795960386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NJRLPD/9SPwDP2JofskXMv+2yoKmM7RqATrYJT9iTM4=;
	b=OHivfavpw/waHBnE3PCp02bgdoczVH3Lr/XW3a7SSMZDt3Q4yOs5cMbLsvwcyAc+qX2U
	 sE0V4VEmIw02YQPLAHHeS4pv3geCX6V+k4HQzJawPXYUMEzbKwdv0hDrLTnMFuKVltFKp
	 /XMu//B9zbVBvbHGnzlJPvo+CxzLee8oPtqszYuNUKrwX8YA2wkvLzo0w377fT+C3G4e6
	 mOkK3ziTL35LSWvftEX0Hq5C+6X0t02lsxJYYNbzrMeMCkuLDwUSZco0qVOhqCQePs+U5
	 fxJ91e9G/ksqPNB2tJN4GeGpYNvJnMA9KYfBRcZVUCq+X+jUlsGjM1Cv+DiF55jL97g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nYeqvirU;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E5DD606A323
	for <linux-scsi@vger.kernel.org>; Sun, 29 Nov 2026 13:53:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E5DD606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nYeqvirU
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-5364042eecfso117283101cf.2
        for <linux-scsi@vger.kernel.org>; Sun, 29 Nov 2026 05:53:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1795960385; x=1796565185; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NJRLPD/9SPwDP2JofskXMv+2yoKmM7RqATrYJT9iTM4=;
        b=nYeqvirUyINRhRFOgDoWcFHK5MgwAPqcN2vKUvDjIZRm8zlU1lyqpM3pmVazzjZgO+
         Rwc3fzvTafZvMdPBJhhHjckUZ3q22hmxD8tjccxqUbd+jJzDshaelDetGryM5BGoGIeD
         QIf4b6kDAlsGfGDVie/cCticL+4Fi7K2sDFCi1Dea80Zgg9g95DNAw9jCeAATvijr9kT
         yuLtR2GLmNvbQetUkRsaIrwQVkQ1t+0u4HMXQxCP76hKyOX2MH7ZsVufA09OlTzvkyPS
         C4i76KN22cRHLJ2/edELthU+go9lD0+IB3z9K94GHVCy4Oa5IlHRW0TX5c6irenll6eW
         FW6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795960385; x=1796565185;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NJRLPD/9SPwDP2JofskXMv+2yoKmM7RqATrYJT9iTM4=;
        b=nbHFK9Ox3LGyQNyAOPhPi62ACT+reooYkm24ctPRyioOx3ZNe+XSJiR+x4LJGcUz4m
         6aVkWtpI6yQwC/gdQpMoVYLlRU3PffrRq/KxbIH6wJwhuf461C721JTdSz6b3In69dU4
         +/iyu5E7pj/EUA+qisefxxh1D//Qgq//zLZb2WHidvWz3YQuAbFVAuULusJsK+7jDnVy
         MtKovKWNuIP+RZsREXr4T+Xeo0Y5LMwcZIFjZyQHWseaBcOQVPZvf3qXDw0/d5Y3Ox/Q
         olD8enh+cHiTmWbWL3/OSPizkWYgeK+XwYfXxiEAo5XU7yaq+8w/2ujGmiV5pCv9f7kS
         XCJA==
X-Forwarded-Encrypted: i=1; AL+hErE/Mbk4BG5A5f7fyJUZ1HQKP/SVStWOcXUWBjlfczuWFiAOuHp1LCPGKyQv119SVnKmrvfjIN4HfUgB@vger.kernel.org
X-Gm-Message-State: APuU4Z+KzzNnjLnQwbOGt51+y/J918ZWIRmXX92VLaO+6UEDTAvtIFqT
	bloq3epGJOl3U9vb/Au87j/GmDMgmuxmgZ8uISOs/I5v3ChnjPRp4P7jb3lbI6q6OxSM3Vs/IjO
	UO3hhlwU=
X-Gm-Gg: AZFdTZcETIwF0iQOxwL2MkSy6M2RY/foN+GBsF0tI6fAgj5Vy/54fNof1o2W19+XnVm
	ysUjCIbPGZUdgcZyqtZ9XCjT7H/SDXl+2oHYspmZBZMvrUAwe8LNwcE+nItDUsV9+j1Y4RHJ2ye
	YmnXWWauVRIQYJ0oq5C9kChRbkRcuDa/3n2uPSiCmWIHPm+yhKa+5sTHTxWVwahWkOtrqXr7axw
	zR7ux6H0qcn2EcFfuR0vGFPVy/izWjddzqG3AzA3QABoZJukc5SgM0HHImKy+a53tDM5TRNSNlJ
	Y/JZm1Bv4rk79Kdd0f31o4EIGVBrLG2MkjCUx21ggNDZCXtzPA4GluN0afkq0HnQ4NCPXRn7tIC
	7t0BjX0VoOqp+E7YYpbFMotGpQ5QjQt7lSbab0Y7mweJAC7kdLbgCWLp0biJwv5e2H62IV/mmQ5
	V+954EDuKpOWlns0TDR5jIlc6ikFZwBND35Dae+f1YfrCCzID8xVyBmg2eXV1qrQar+9GNrRb6m
	q3s4pv503UsvbLB+vNsJ1U2xudcx546gJ2hxnso6LvIcCvMEOkbomBw3K9BczwzgoMuAx47tHCH
	Eo4+ReAzotZyeULCTleVGPbFN2P+zFpN7r3RA22yvoI7NjS/uj710e3ZlumETqBXAzaCX/5jQNN
	txA==
X-Received: by 2002:a05:622a:5984:b0:54f:863d:92c5 with SMTP id d75a77b69052e-55d76a8a4f0mr584275101cf.68.1795960385270;
        Sun, 29 Nov 2026 05:53:05 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:3c29:a645:a023:b4a7])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a15b99sm267880426d6.38.2026.11.29.05.53.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 05:53:05 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH] scsi: target: iscsi: Free dropped Text commands on DataDigest errors
Date: Sun, 29 Nov 2026 08:53:03 -0500
Message-ID: <20261129135303.80812-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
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

At ErrorRecoveryLevel 1 and above, iscsit_handle_text_cmd() and
cxgbit_handle_text_cmd() silently drop a Text Request whose DataDigest
doesn't match. When the request starts a new exchange (TTT 0xffffffff),
the receive path has already allocated a command and a session tag for
it, but the drop path returns without linking the command to the
connection or freeing it, so each such request leaks the command and
its tag.

Free the command on both drop paths when TTT is 0xffffffff, as the
NOP-Out DataDigest error path already does. A Text Request that
continues an existing exchange uses a command that is already on the
connection list, so it's left alone. The PDU is still dropped silently.

Tested over TCP on mainline in an arm64 QEMU guest with KASAN, ERL 1
and DataDigest=CRC32C. Before the fix, after 140 Text Requests with a
bad DataDigest the target logged 136 digest errors and a following
NOP-Out got no NOP-In within 3 seconds; with the fix it got a NOP-In.
The cxgbit change was compiled but not run.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex) and this changelog with
Claude Opus 5.5, and both were reviewed by me.

Fixes: e48354ce078c ("iscsi-target: Add iSCSI fabric support for target v4.1")
Fixes: 9730ffcb8957 ("cxgbit: add files for cxgbit.ko")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
A reproducer is available on request.

 drivers/target/iscsi/cxgbit/cxgbit_target.c | 2 ++
 drivers/target/iscsi/iscsi_target.c         | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/drivers/target/iscsi/cxgbit/cxgbit_target.c b/drivers/target/iscsi/cxgbit/cxgbit_target.c
index 3698f2eb097e3..b9abc735284ee 100644
--- a/drivers/target/iscsi/cxgbit/cxgbit_target.c
+++ b/drivers/target/iscsi/cxgbit/cxgbit_target.c
@@ -1179,6 +1179,8 @@ cxgbit_handle_text_cmd(struct cxgbit_sock *csk, struct iscsit_cmd *cmd)
 			pr_info("Dropping Text"
 				" Command CmdSN: 0x%08x due to"
 				" DataCRC error.\n", hdr->cmdsn);
+			if (hdr->ttt == cpu_to_be32(0xFFFFFFFF))
+				iscsit_free_cmd(cmd, false);
 			return 0;
 		}
 	}
diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/iscsi_target.c
index 2b4956f46c132..9810e3dfcc1ce 100644
--- a/drivers/target/iscsi/iscsi_target.c
+++ b/drivers/target/iscsi/iscsi_target.c
@@ -2300,6 +2300,8 @@ iscsit_handle_text_cmd(struct iscsit_conn *conn, struct iscsit_cmd *cmd,
 					" DataCRC error.\n", hdr->cmdsn);
 					kfree(text_in);
 					cmd->text_in_ptr = NULL;
+					if (hdr->ttt == cpu_to_be32(0xFFFFFFFF))
+						iscsit_free_cmd(cmd, false);
 					return 0;
 				}
 			} else {
-- 
2.53.0

