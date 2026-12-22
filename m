Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972365;
	b=boUmJmyUEjBtDVa1tkaQTvjH0OLkejk0SwsRV5E3iJdelN1M5W5/ti5IaKlxKsljLF3V
	 1hnBqeuH59g6SXZz3cCywshOoO8ZZU11xPm+NcZ+efpuumLz2CorwpEoyP/A1meXEK5zi
	 9/gAVUdtySphhs4zcXZQA0ng7FhwC/7foHsktadi/DWiUyz7bV0Dq8mmIIIdXwkXERotv
	 94z7RH0FSw+g8Wl7CaKOehTNTWXXqPapW88xm8Fb1NHREyRowNyYGO6yan/aZqz+XOx7q
	 ecTNMS8tPPSlRttYUqMBT3wlJ1MU+loWIjaFdhC+YgvlLAKql/YqXtdWNDC4RR9H3Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=7wdX1UScd6/UlfSB3bcXz5Ub1v+LTB0ZPGVLujB74Y0=;
	b=CKkRmUuxjBObCRwBq7uLXRHpIHrfrhrpoSfULGgLuOhCi5oKvgbD3b4xCYGLdwKOrThM
	 3oF1RD4ASwhv8H+OW9aQgOFq/Q10DuDVE8B5Ch/McAok77Epsrtiial9RzzOOVpmuEfwT
	 377hDCYWoMTUjTtGApWTDEhr+Gt54lrkZgghvedUePvS5VxbKqrejt+Gr5dql/3kym87O
	 uCXm9irK6cNLKUnuGXgeLF1C3rDaXGvn8giFDI5KC2svC6OuxPokH1/BUhq/qIckicmXa
	 Zc5CVWnuN0poRSbbdQNYDvjuCbu8d5SDm2gWa7WqzE+LalF5zhClc5LqaA9KxjdR4HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EHY3zadA;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C264606A31A
	for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 20:46:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C264606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EHY3zadA
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f720af013eso8199205ad.2
        for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 12:46:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797972364; x=1798577164; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7wdX1UScd6/UlfSB3bcXz5Ub1v+LTB0ZPGVLujB74Y0=;
        b=EHY3zadAbElIBW+ZWveiEsy7USdoZBmDWi8FO/b7ue/i+tm9BEujRjgakvBaMQnQL+
         Wr8tKKzXneCGWv1oWo337gEilKOI7NGm9U9mMHk5xGOKcp/fvxMgqPg3szN/fHBTc+bJ
         9HFt5zrGALBHm7i4uN5W0AH0pDiTpKwSgRIXtdFfEwLn4xQ393wMhrjdJ/Ibxt8esVFx
         iDXIqE/zXiNIvc+proMLQBnzEVNtn0wzYGLlCYXwowSTR5yebCxXI+MjR8nhdqenPmK7
         pNcT8pu7FxvPEsKub2EwmqTp25v0TeHBfMkMaVMUsx+tmMHxKOY9WmThkoMdsIi64twy
         rQuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972364; x=1798577164;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7wdX1UScd6/UlfSB3bcXz5Ub1v+LTB0ZPGVLujB74Y0=;
        b=hK2bQjc64fG+UHHUmKybdK/lSS/X2VBnXOfRJlnR0zOVC00b+yBmzuXQjkuvFROUBz
         TVaC0AtmEzPffQZ1Btlid0DWmm/auu65E7ngG1jsUJDlJ4A8XsvWIKUPD0Sozomaw3nH
         UqOKactim+0yFIlmqStXL2x3D5cXp0ZkTrkRxZ5e4J/aXYMKcgowJIi6kv+b/x8TESXU
         FsGPKCKU/U1XReEnDsvbKwIp3D1rxvJHO7KQEPa9nimdqFNvUcTFbEvVAUW+UzX+TtFk
         +9Z0Q9wZ3G3907N3tvABBYiN02KYFgyIcaLwrmMUfEFqlNM+SrdwdPG7JUOaXqqgCoO9
         QZfA==
X-Forwarded-Encrypted: i=1; AL+hErFGSN3rg5ZSX78Deki7IeSMxTJ3+VZGlmiubIOPgiIHygdEr5sV7DArfNa+Elflks9vf+juL3Rp2u2K@vger.kernel.org
X-Gm-Message-State: AB4q+uGpcFN2ZEyHbzraTUlFfJ+2BnLpuAYXF5OCJd6SdH0ak0RsYlgL
	uD4bH4QVfLEMVAcCnLpDqnsEVe5UYF0bh2lKOFtJO4KNYjK5WbcdSr3R7LwtfTs1JCM=
X-Gm-Gg: AZFdTZe7mZvIDSUENtmtghq6oLTNeBeC3oJpi8IB4/6ipuxt3Tjj1AtQOlX+imdyh1P
	gS/FXwyTC7vYK4im6GG+4xMzsh+gVv5HZKg/NXj+/0rutKctJHyttZuHS3endZmlnv6h5B7pVJQ
	w0kbAUhS+52Rz8CmOqQkzuNPGyWBK85eL87HsQldU2HBs2P+SU9FK+MK2fcrWYDDJUqlbbpdOn6
	NA1uWvvZ805rGfJpA+KDpjYeuvhs45sL6XMReef/XCMh7BEhk2LQJa9fBY5fFpjYdRvdlw6ZSWi
	DUr3UkSkZOQdC0WWF0x90IIKnaeqkjWWNAD5MxhwWSBPGRfz2zwijmFVwxdn+b1stzeSqq6of3e
	7xopv/xuCEaDBvUWNovJDZlNUxe6yLkoBQnMea1fiaBVwnsuSKxcbSIZ4Gg+ss147ZeJ69o+ctX
	PG5wX8pHsR3Q6HKh4UKI5e67A1ajHck4ihzkvfs4eXQKeDzGPNvcrCR47LOkL9crESdStRj+jV5
	EE5K3xpZZuZ8/7gK3kDvyw90fSRGnQVDwNGDm00kNtR8iHeNLIdtQYHtB824p3P4YtfQJVcM9Ei
	kbwcuESmAC2uJTAhmzA+R5Ur/vfQCMNeJqDwv36UgZzI+yGzgEmdP2BS/iARdRuwffWzZNlavkU
	CCXpUVjudYCW9jHVugA==
X-Received: by 2002:a17:903:32cc:b0:2f7:4b45:29a3 with SMTP id d9443c01a7336-2f771d44002mr26193545ad.6.1797972364289;
        Tue, 22 Dec 2026 12:46:04 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f594cb6e6fsm74898965ad.30.2026.12.22.12.46.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:46:03 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] scsi: target: core: Three persistent reservation registration fixes
Date: Tue, 22 Dec 2026 17:45:05 -0300
Message-ID: <587aaf39-8803-4dd9-b42d-a132f4a2fae5@gmail.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Three independent fixes for problems found while testing persistent
reservations against LIO with two iSCSI initiators (6.12.113 target,
fileio backstore). Each applies to mainline on its own.

1/3 makes an allocation failure during registration report INSUFFICIENT
REGISTRATION RESOURCES (55h/04h) instead of INVALID COMMAND OPERATION
CODE. The failure was forced in a debug build.

2/3 releases the LUN ACL configfs dependency that a SPEC_I_PT REGISTER
takes for the local and every destination registration. Without it the
mapped LUN cannot be removed afterwards (EBUSY), and after a bad
TransportID following a valid one, removing it hung in
core_disable_device_list_for_node().

3/3 stops three lookups from taking a pr_kref on a se_dev_entry whose
reference count already dropped to zero. It was found by reading the
code; an injected delay in the lookup reproduced "refcount_t: addition
on 0; use-after-free", a 120 s stress run without the delay did not.

These are separate from the REGISTER AND MOVE pr_kref fix sent earlier
today:
https://lore.kernel.org/all/88d5e94c-4704-4d32-ad5e-08f354102e03@gmail.com/

Not tested: SPEC_I_PT with ALL_TG_PT across several target ports (the
test setup has one TPG).

Ciro Iriarte (3):
  scsi: target: core: Report INSUFFICIENT REGISTRATION RESOURCES sense
  scsi: target: core: Fix LUN ACL dependency leak in SPEC_I_PT REGISTER
  scsi: target: core: Do not take a pr_kref on a dying se_dev_entry

 drivers/target/target_core_device.c    |  8 +++++--
 drivers/target/target_core_pr.c        | 29 ++++++++++++++++++--------
 drivers/target/target_core_transport.c |  1 +
 3 files changed, 27 insertions(+), 11 deletions(-)

-- 
2.55.0

