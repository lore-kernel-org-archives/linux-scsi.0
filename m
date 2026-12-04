Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363258;
	b=bL08sYe2/XHMToACLNaN1sU/8ankBPsLJm6+oavsSW6x2IfQ1Q4kgLlSrMUxZO4oue93
	 cmtUZJzCV3kavXNr9B3JRmZ7imKSxgybnS8gqIc2m2z6EbSD+6qOUIyZW7VsBboDZGoEb
	 F7RNbDOy8qG5b5gv8qXX4qT+QCkthE8R6/URc0e+BLXP2xO3TnLesDXd/VsoxhBzGMYch
	 Oe0xPhnx8mG1zwXS+izdvsvinzWsz9rSLH+uHVwOB2RyhVIY4JhbGR/1hjs3rEKLCu2ts
	 /N01zbpc5Elztm3Fc4DE5G+jPIyCqVW5p22gMPHX7c61+doBSvvJ2JnzeiCRyXYuJxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=800osNx3yCE6zYajgX5+6qgY6lto58kn77yKJglh1m4=;
	b=QLcivTl4UFfCFHuy2iRFOQkKF6SFqjXO3farCWC5T0B17ukPYTKd52lV9E45M8bJsE5t
	 psZMuSqwHGXC2pEXqTfszva5zxAzYvltaXP2xnXcTkkP9BK/IpvicJdw4kDroHjp1kl3j
	 iNe2z7H/zuXUquNCqw7IU8GCWq7adUHFbO5re7tDZkMnUtBo6f73MQ/6TNOX7CIzyEots
	 +/KN/X7PCkQIXVyw+wZe+Psy5vyFj2tgoec8CJUQTt9N7FOGa4bVdNMxfRtLIHS0cBfuz
	 ZGmHmUdOfElFYWiIXbW3wIJ6Ha34CyFgR0ekA7PFFRrmvOpPtPKD/FzYGQMBrCcZzYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sXBvyUG4;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BCDA606A322
	for <linux-scsi@vger.kernel.org>; Fri,  4 Dec 2026 05:47:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BCDA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sXBvyUG4
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-55ade1de0b4so3611891cf.3
        for <linux-scsi@vger.kernel.org>; Thu, 03 Dec 2026 21:47:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796363256; x=1796968056; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=800osNx3yCE6zYajgX5+6qgY6lto58kn77yKJglh1m4=;
        b=sXBvyUG4orv/V5aAGCuCZs/NYzW4VnK3pqQalEpplxKj6CzO/N8Sxe0z9oy30s2CoK
         52f+H9ZhGjUV+Tam4LgBDnunYsJbvSYwQ7VDO3pW9Xef3yQFP6tQYxmUaZcOZrnfCfxp
         KQoS3rV0tFdQZgbekjFaEVBWxUVImxzIDuBvGqhnpSYGi8Kq7IH67lu8q5mWMaSAdBFs
         eaOtq8sNRClM2yRH70PI1h4Vso2rPZIfWgaOj7n/MQt+iUqLuiHPc4fer4RBYPOkxGo4
         hJhANGoRusYmCYywR0ar2Qpfr3XDFdEkGSh5eAhPDb63vdGZRrRHtj7tuwsHxUsD3itV
         QDFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363256; x=1796968056;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=800osNx3yCE6zYajgX5+6qgY6lto58kn77yKJglh1m4=;
        b=gnED/DB+XAyHZojrqUAcZhOjyfqMRAjtA9sJFOzwtY6ZVo8xQ7h2pSpXo8N5N7gCUi
         xtnmn7GvGuNJFR++fbO0a78qRshbXQPe5s45b96OwBVDylws8Tdc4ElOY7MiTGXI3io9
         yUTDo4Q35WF1/W2BB+2kzRjhhX2y0C4fUMN9ImQdPTFSx3kQXPZlcw2vsdcgRHaehs6j
         Xdmz4Cg2J7vPd/1Pp+jUYYIIr56aheulAr6Tzc9U6VxpoyTz1+1GgrAxZYlQ0LAyclsx
         2jGh3E+Cphd1FEQO3zRie3b9CzGnrE3bWAlS1M+zQkDAUc5flNgq5q7rLUza/OrBcZ4f
         QVlw==
X-Forwarded-Encrypted: i=1; AL+hErF2ElGqqkFnVbijeUaP38uRJE9oe/E6PHH5LYeoGmBKFYNFwX2auKEhImV7WS8ydsiVWbVd2Gjnh4eC@vger.kernel.org
X-Gm-Message-State: APuU4Z8BQLK300i6HO84jF1XTn6xLpAhEfiEMo9X6w6YVs6mNZDJElSG
	SZcB8UQuzlUvAjwTPk/rTBrs1zWYykDgyDlFxlk9SIOfhEySxbSLnbH/DSxxfC3o5VI=
X-Gm-Gg: AZFdTZd0+weIFDodK1JJQNnENfTOwbe6jI5taggRe2RqMzFAjx13sc1joJnTiVaU9R8
	XyFdGIoc0Ih8dFFksOOy2nQ8ZImF0PaU6eVuw8UmMKGIAKzL6IKDmDnn0rNsnez2ECBzCoIfGTU
	MHJXr8O0iQpmoZZksgWi3XQEioAVry0Q9NlmRLe+QnlEj5/1ADjJxEjS32KUO+gHQsLVYKkXdrg
	HyjMyoYstfBmcQXkmOuaBJSOj8jI5NAa7YftG64LuzOFJNhH6RFEQOw2+sERMLOthLnoM1gTu8r
	Zvte6xmqQ5ZlVL3Y+dc+DoAvBnzI/n4XTUZhRS7q9kgwFPww8cI+YP4de0L33+4MSaV5qnlaQ+I
	xxFj/Lla54FHF7rXRP7FRa0d/c/r4zwm4mH3u3jjVgYCiCi2LWgfS9Ol55oN6DEiceatLz4+ELs
	friDsX3yH5cgGfIZ6NTCH4w2I6PCxuY1znQp5drXenmSRm9nSrkpdjvaH1OptmFiPDvoV79AAWv
	lgSxv99cEMSk0ItKsnpzMhwWTYklQZcgjqcTsy/HMTlm/OSKYYlT7zL5TKEwAcBmRqi0qG6QGA5
	qk41HIt9ANVO01TMBB5zhoQ5OWwMTkgTjia0pfBwyQAZMtJ2bgsr0mrxiRBDPLACn96U799EaQT
	iB2mpHDgbDakft2gchXoz3g==
X-Received: by 2002:ac8:5716:0:b0:55d:6e81:2034 with SMTP id d75a77b69052e-55e38d7c767mr12236991cf.44.1796363256455;
        Thu, 03 Dec 2026 21:47:36 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:62:766c:1c4a:276e])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e3666ee05sm12414581cf.20.2026.12.03.21.47.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 21:47:36 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH v2 0/2] scsi: target: iscsi: SendTargets reject fixes
Date: Fri,  4 Dec 2026 00:47:33 -0500
Message-ID: <20261204054735.45435-1-bugs@stellman-greene.com>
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

Patch 1 fixes the leak that the Sashiko review of v1 found, without
changing when the connection closes. Patch 2 is v1's change, rejecting
SendTargets=All on Normal sessions, which now closes the connection.

Andrew Stellman (2):
  scsi: target: iscsi: Fix leak of a Text command rejected for invalid
    SendTargets
  scsi: target: iscsi: Reject SendTargets=All on Normal sessions

---
v1: https://lore.kernel.org/r/20261130063456.58615-1-bugs@stellman-greene.com/
Applies to v7.4-rc5 and on top of the SNACK v2 series:
https://lore.kernel.org/r/20261202165734.51018-1-bugs@stellman-greene.com/

 drivers/target/iscsi/iscsi_target.c | 5 +++++
 1 file changed, 5 insertions(+)

-- 
2.53.0

