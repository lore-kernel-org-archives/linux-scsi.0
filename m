Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934622;
	b=HDwrc0nSaxTx7GLxLb4VPfPQ/U5Vjl+udQi36RLoPO5qyvYHrwVTADU/qF6w5uIxuL9w
	 G9Sy7dnLDok3ghXbjhAAp6kKN5Xn6W3AVHPy8XaTXDVhL/Kk2q2DQoJWRu6INYCHdullS
	 5/1T5O60fW+SWK788fwplIlLm4O+QVaIwwwnemk2Fq5Z6O3zBgnTchIabB4xddY4tXi5N
	 RNAmGT11cBXZaXJ+TOzoKi7t9oopVv6cc+QkiSr0QaAw5edIBdlXW1HmSqGE3IDujuafg
	 Og4wMzSTVtoKhSYDzDQuCqvZLGEKZAaZnIUpBSrwtTxgNYkuONGbMzT1yJ5YegwkI1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=tOCuSEYL3iyqSBzDy0i8yb2zVps00mRC7Z6J2Ti7mVM=;
	b=Hy7K1NqgqSGGzJdHtpEVU/qFtvQt9rJzVTygjSewyvQLN9muhtc90Nckps2kfLuodt6r
	 BTFPefYP/HthOuj1sYnMzagstrnMttF/VgRxHklt4KFf+WGJA9B5EAi0IBRx4YtsZLTq9
	 47zSApZqq6NjIHZKFYi+90TVl7pOS2Jp9abQ6KrfiFOoxPE6SX7lBhmcYmQes5F+wsVML
	 w2JpgB1/pjFAa28Hb/4/BAg253B8rC6iyRT442lrMyTDQV9/CJ7N7LFol9Dw4wcPoR5Yi
	 HbOJB5l04EVjF8UHcPBtpIq0/HqKb8OruQNXbeiCqphdHXR7J5p1Yr+YjecLGrPPxAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e0MYfdw0;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FAD0606A337
	for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 10:17:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FAD0606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e0MYfdw0
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so443229c88.1
        for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 02:17:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797934621; x=1798539421; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tOCuSEYL3iyqSBzDy0i8yb2zVps00mRC7Z6J2Ti7mVM=;
        b=e0MYfdw0cMGWqAgbC5HfAQqYRtTyZ3VEemr4vrU7m+ncMtgCSrr4ZHevNZ69ZB9+8R
         Abu6HWWdEMpT3BRTjbnEZ3eETVi5NOd8gODt3fxtNHdhwqJkIR1hG2hLWzQSFB5WPg3s
         1g0t7sfvsT3XsbLu7mERuiZSqRzJuvwN27B7hBDfyjHdiqkSt6XSN4IRsC0RicXhEz09
         S0hBlmQRJNZZXMiC3DC3amKKQeRy7QSgMFT3TQd4ayFumNCp4N2DhvfnT9+IppxfzYZJ
         DAh3DPm61fAk4x3ejFSb37WGQ787uP97e8b14LNZi3zOas/wMBylJxaHV2LsaKY24rje
         GE3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797934621; x=1798539421;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tOCuSEYL3iyqSBzDy0i8yb2zVps00mRC7Z6J2Ti7mVM=;
        b=SOrEBuG8VU6iY1JkdwoySKoGooBXNzwp2p7h+n1x/2YHyCWkO9jOGtstD0LgkEd/zQ
         oofAfUbIq0N6t9HrhMfKtzV1k+JIJREEhfl+q4MEsK4FYA1XsG42DJpvDi9xF6OAjARv
         345xYOYq8E5ils7UuxX+JLtGO5VzXSH/Gzu6GxuhIahu7gof446Ypz0YwQakjaqMeHOt
         CxKcfo/VEj2ChVuh+s7Q3X41q8XsXVp5Kgne7uvomjUHhn6SXTYwI0Fvbh8/I7bSnoy5
         CgeRx1vZkfKBMt2tSaJh2pzz4q60wm+ZYZ90dyTTKuTAe5dk+sMCV5yf+QvV8L5C4gTh
         EqCw==
X-Gm-Message-State: AB4q+uHS4P4jIov4vZJ1DsPMMT7WrYWv4T69dIAhW47d5nRjbOsoGpvb
	LrIDFTgRf7zBEcvl3JiNp2ufqRm1C5yxBCPnZ2OxDfQmrtJsJZToxvs3
X-Gm-Gg: AZFdTZe6FhpYSWQ1phcgymjGNe0uSSEucrsD1EFmTfkw2wFwqLssFK/wLrh/2ducYEz
	FOD938Le6EVHJG3OJj2+shRx6BBfEJtnyxr4D0hmKu6uKgW8c7KKkR/M+EDBm8htjemM149ilOs
	qVwEf7pGOVLvwCAkgcgtWZjSoVO8xzFfiY3riBvjUWpPRFgmYCpaISJz+UkcWcb6Qqy4sgnQylN
	Wg2k2h/n5f06r0r7BsVjVPxw8DMQDpbt5v2iA3O+C0CGBmpC0KsgJ22LQX325/7lcjudWPk/1ww
	2kWWZZilkCaqAIbMCll8bsK7zI104qE+KZZYHr8UtAiWxx7vopwKHuXTO85zEfDnrrMy9AxYbi6
	XnK57zu3adB+AHaVai9+wvoIV2lhqcyDZdwbQWKHtHxeT0+yWshGEli0waTYjifLAFfDrQWErTp
	qnku9EZ6b/YaSVfjsAcYA6ZP0Y5L3O8KU7WRBsA48Oj5/f8IE2Q+n27Bpc91hH1yGbDd9k1jBbu
	PDKUw60PU72ePtfyzby/cgZSSmgE7AWK3rnTG1ZEfZ1QLX5SV2pkGCfUqzREE+3imFPqkND3O1P
	71HUzCBa9PDAF6aRJC7AGq9phEgwPov/H8G6qq6Ln3awYboxNKgZ8VM9zAqE/UMAYbPrDhY/06M
	BrdtODcrYafVbLmJU+S7b5rwTUHeOy6wy7OTcAVLlR0IHSBha7ZHZ5qkzX1kURVoFO7O/9U65xf
	66x9lFNJtvqjqEqAx5TkKR2npiBRWwtzh2J93iL0noJWmbJBWgifif94T1wCd+E1Dy
X-Received: by 2002:a05:701b:4506:20b0:1b7:7c3d:5521 with SMTP id a92af1059eb24-1c9b7f9c489mr1489568c88.15.1797934621206;
        Tue, 22 Dec 2026 02:17:01 -0800 (PST)
Received: from end ([113.199.229.131])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm34218755c88.10.2026.12.22.02.16.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 02:17:00 -0800 (PST)
From: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org
Subject: [PATCH 0/2] scsi: target: Don't let the initiator's EDTL trigger allocation warnings
Date: Tue, 22 Dec 2026 16:01:50 +0545
Message-ID: <20261222101652.24000-1-sujaltuladhar1231@gmail.com>
X-Mailer: git-send-email 2.54.0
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

A logged-in iSCSI initiator chooses the Expected Data Transfer Length.
For CDBs with a 32-bit allocation length, such as REPORT LUNS and
RECEIVE COPY RESULTS, and for unsupported opcodes, nothing limits it
before the target allocates for the command. With an EDTL close to
4 GiB two allocations are larger than kmalloc() can provide, and both
warn: the iovec array in iscsit_allocate_iovecs() when the PDU arrives,
and the scatterlist array in target_alloc_sgl() when the command runs.
On a system with panic_on_warn, one PDU crashes the target.

Patch 1 passes __GFP_NOWARN in target_alloc_sgl(), as nvmet-tcp does;
the failed allocation is already handled. Patch 2 caps the iovec array
at what one PDU's data segment can use.

Tested on 7.4-rc7 in a KASAN VM with panic_on_warn=1:
- unpatched, one REPORT LUNS with an EDTL of 0xF0000000 warns in
  ___kmalloc_large_node() and panics the kernel;
- patched, REPORT LUNS, RECEIVE COPY RESULTS, an unsupported opcode and
  WRITE(10) with EDTLs of 0x40000000, 0xF0000000 and 0xFFFFFFFF complete
  with CHECK CONDITION, or normally with a residual, and nothing warns;
- 1 MiB writes with Data-Out segments of 511 to 262144 bytes, and
  48 MiB writes with segments of 7777 bytes, 1 MB and 16 MiB, read
  back unchanged.

The problem was found with Claude, an AI coding assistant, while fuzzing
the iSCSI target with a raw initiator. It also helped write the fixes.

Sujal Tuladhar (2):
  scsi: target: core: Don't warn on initiator-sized data buffer
    allocations
  scsi: target: iscsi: Don't size the iovec array from the EDTL

 drivers/target/iscsi/iscsi_target.c    | 9 +++++++++
 drivers/target/target_core_transport.c | 2 +-
 2 files changed, 10 insertions(+), 1 deletion(-)

-- 
2.54.0 (Apple Git-157)

