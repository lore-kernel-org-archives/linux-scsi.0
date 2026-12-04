Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409792;
	b=Yqg85Lm/WKoh5wD+lFr/PLCZ/3nCtMA/epnydfrDOMvTsgqeeA1BbqMl9LYg3REqSYGF
	 amJJ2v1Zhx1eJNk6WRt5XDKdYE+mPezyMIf4uFcCSiQ2mc7M6M+lXUm1Ti4iVvQQMtUQH
	 kaY/Y0YzkuEnyY0KIoLj8BBh/XteGaKHu2U3fz3shZ0zC4vwaFkz/3xeG2mzM/teeMNDa
	 lTvcVzt+0RAqOSeA3dNk+bz0tSDEJiXWtl0uS0C+0GRhIsmC0yodnmdD6+qWhH6ejw38W
	 cnJUT8Q8Y+9pdrtkmGzERpixqE8Lbp7sAdDLKTaUtdLVOB/fXBF5SDa9T4ye64InYew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Nn14PrdU7G6qNYtmw3SGBAzH1I1ggbjUrwIwiG9Bkz4=;
	b=O9J6VLqoX+eW9hn+jc6bpzFtydQtAc+6q5aYCJ2WmjrpvH6MibJGf9V56gaE3BnNPWQx
	 3Oew1aJeV7INHzqh0pE3n5RVSesFNLeV6FnncEhyh3CGO+yHvXJHrl4VO2wswTBT8NxDA
	 wIH5WN36S48ve5Lm8dHUhMSXwFr2arj60jnHPath9sNKYrXe221nDqVpPOYxKweL4Of9o
	 Lxh1dxf8KflN9QdaNGAFwrNKrDR4pB1YmnwZs9NZxPkAuX4CK3BW8yjhwGWyzMZufvphB
	 VLdFkzf2ILLHleS+x16iqcCOqeE2JNA3VULPYytamNTeQRaltoUjjyzraIO7VOAL4Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=j9nQ85TO;
	arc=none smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC122606A688
	for <linux-scsi@vger.kernel.org>; Fri,  4 Dec 2026 18:43:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC122606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=j9nQ85TO
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-921d2f3d65dso13773546d6.2
        for <linux-scsi@vger.kernel.org>; Fri, 04 Dec 2026 10:43:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796409791; x=1797014591; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nn14PrdU7G6qNYtmw3SGBAzH1I1ggbjUrwIwiG9Bkz4=;
        b=j9nQ85TOUGaWJNb0wIlKnzd1Mq5SM0jVIK3NvXgSR4oJWzxBgywH2w+mOsvvVKtVfQ
         gmZpJIT1sWBP6pF/P5M7lT4EspVtt6T2Ew51FdzwZ7lctJ2k+mm1BKvZiZD7Rl4YEIKf
         CH78/2afuNO+iXC3T14D5AmRuAZ8R26EqPY5U9tOgzs1A0owbWrEgcLOJH8Z3EFJiw26
         nVFEM98iBAwlH44SUNUqJi03by3OKYBUZnlh4s2pm46ZGG6O3JPCIOlEbjY4CpddRjwl
         BjJsVfamhlGJf1xg0jWnqjUKs3vb8ufQdhqJag8+cZFQrDu5Dqn3jjdm9qre7Yd9FijZ
         Rn2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409791; x=1797014591;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nn14PrdU7G6qNYtmw3SGBAzH1I1ggbjUrwIwiG9Bkz4=;
        b=jk6MFy/oRL6DnT3p76Gy0gKbzav2NgzevIeyoDNMQFSYayQ1UFVMXEsYSk7Cq9zYKZ
         +Q1D3ONXUMlfbKg5bUi6sQZiaC183ArXScZRk+tk+4Dxre2NcFcouVOcu/di5lNTm02V
         XFEIntzvfAsMj8ILDsRbpMv58p63FiXj5ghJ7ghSAimkaAlbMLxKEppk1IlLLi1cdQsz
         hWadooAaTdAPJ48qTCiWE+DTp7oSTRZxpJoO5MLnuJ8xtIZkHhHlTkYwICHVftAhQtVO
         YkeS9hD9d8f//esggR5GKKaGjdlxUtx8feIasCIZHud7eKhCwhENBWF/iB8IB9Di7mG5
         wo+A==
X-Forwarded-Encrypted: i=1; AL+hErEHPFCfaztd2FyjL38KTJgH1deFc6OJyaj0fDFNJsOEIfad8w68twpV1zy3VB6IQ7Wbij+h5bFWNyv0@vger.kernel.org
X-Gm-Message-State: AB4q+uHJ8f1sl60JcktEmESGcKpvoBm1/ly2bLsKjQv85fUn0i6ejaEJ
	606/JoUQ0FyPP7XwSIKHZczu64Gq/Au40Uf/mEucHHNnVcJp09hxG5iJtFfw5DEEJ2U=
X-Gm-Gg: AZFdTZeGoucsDjgknzvJNDyDitcaw63uMo2kZx4AlnU71JrmTAjYCVIea6Zvco9DcAq
	O3uBtx6oMulEZm3EM+5QjPWDInQSuaMgn14511PprWv6TNkHyCx/Twi1j1wAG+eZ4nc/iQ5/ygK
	BbVn0EMpY7nlv0eBFj+5OmxGRXmYitppeydb0M3C5d4nDEzMFK/rdbZVeYaZAbSqqcLHiqLRjyE
	9fi6ClBMQS7XpQuqXCzyFs7Md7DhFQbpuUYPvIFfjc+9v1LPSGyrbsoXEqpIn2q1HI3yGUE2MSq
	iSAGPEs06UnA96wG7cizGwwCEtLvbvQO5u6+6oRr9opdBcrgZDQLvL2DP3iN2nRRDNbAWDWni1/
	C+C99WVBYyg/9qVopaFC1N3D/y+74LXTvZaC960XxJJ8zbM7Depvd1q5ukuoeTXKC61EGMcQ7sy
	hyaEvxJtQB3G02bnzEO77nsB4HerlF93+4DlB3rEU99KWMAvL5GRFe+Y5nJFduNf+QZCmgELnHn
	dYNpCY5PwPcjm4MJMlvJyppieNaMEEgetXr7ZYEPydioA/+MICf+Mrjg4o2GgwQKat4iaZk0u8s
	gtUABa8XL6xX3H9CaDc1b/sybj0qAOkCH4ukoYfYWPL1SMmXxo4RL9W1sBT4f7FxQCwtxCZ4yTH
	D/hLhmeYCKRAYqc9vhi3B
X-Received: by 2002:a05:6214:260d:b0:921:4c11:f6ef with SMTP id 6a1803df08f44-921e23b8591mr50701806d6.1.1796409790780;
        Fri, 04 Dec 2026 10:43:10 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:62:766c:1c4a:276e])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05628bfsm28591146d6.13.2026.12.04.10.43.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 10:43:10 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH v3 0/2] scsi: target: iscsi: SendTargets reject fixes
Date: Fri,  4 Dec 2026 13:43:07 -0500
Message-ID: <20261204184309.70952-1-bugs@stellman-greene.com>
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
changing when the connection closes. Patch 2 rejects SendTargets=All
on Normal sessions, including an empty Text request that reuses a NOP-Out's
ITT, which the Sashiko review of v2 found.

Andrew Stellman (2):
  scsi: target: iscsi: Fix leak of a Text command rejected for invalid
    SendTargets
  scsi: target: iscsi: Reject SendTargets=All on Normal sessions

---
v2: https://lore.kernel.org/r/20261204054735.45435-1-bugs@stellman-greene.com/
v1: https://lore.kernel.org/r/20261130063456.58615-1-bugs@stellman-greene.com/
Applies to v7.4-rc5.

 drivers/target/iscsi/iscsi_target.c | 8 ++++++++
 1 file changed, 8 insertions(+)

-- 
2.53.0
