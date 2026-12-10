Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908435;
	b=mpwms+0idNXheaBSiFqNldwPWCfP9CDajXVwG1sAEu2Oed4RXosALm6b96LTqSiG+sEI
	 T6m1RT2aRGVco3WaNtWFXp5INMgzQVjHZ2SNf3ddRA3oDUlsyZyKW4LT5e8NM6DZ7iJYu
	 uyqqEdwZvrGZpAb9nL9fitAnpf0YR0+2RgvMscikFAW6VCAoDiTWRR1ntr2IXPD9FyhyX
	 f00qb3p3tadYayQL1M+8aeh+zRBsnPtLs32aetHAodw7kG8zYBkl1nLJbW56yxmeQFWz6
	 WSrf7KX0+04cGaRYyjcx1NXIldC+nDJ6aiocOQRtOd/tupItWNpA1Svj5Pdn2+oU9pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908435;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qYozLNiBmwb3gYGAZirNtgQkkSbdAiro/7E52hbrbBU=;
	b=pGVYZ1K8mMu5prjQyKwt8wqd4xjLhw0LcSa8ECwZ4MrbKOta0FfaWTTp7SzbKN5DabkF
	 8+l92OsEl3Rc99lFAaQUE6yY7I7VMoEfOJQb+snmBsCuYVZHChmyAJ8kAauhgyDpJF7R7
	 Pf92jHqHalm6YGeqyxJ5iiTjKg9oTahUlL7HZMlTDdw3W382Dr73HjHNtZjn5a/bApIxT
	 RfMwFs3BSrX7erF+WBsFOf6lNCgLhl9zj3naG5DhyMdkLUl23nZ8G0TDBuiG9VGBit3sz
	 swXYLGt7ZKq+S2tOuE2LGPhR+0IQQkn6+XUJPUEbCBD/VjDko/1NEiMJTmMKmJsX7Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FtmPXCEk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEC31606A336;
	Thu, 10 Dec 2026 13:13:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FtmPXCEk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 040C41F00A04;
	Thu, 10 Dec 2026 13:13:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796908435;
	bh=qYozLNiBmwb3gYGAZirNtgQkkSbdAiro/7E52hbrbBU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FtmPXCEkD0ZfeHm1s2Exa53agAKeup9iaYDjo3QHxiPxaF6Kw7Ek3VG0Bhp+1c6TK
	 jYcpb3WcKClCBxZWtLWPhg8qRhV+C/8V1//DXX9S1BIiCHtr1PuOhkHuyNGLiwmt+a
	 7JD5695yL4DkW7AwktALWBSnTx7yXAZitCcVSYlaCsJ8jmIFXzwIejaWtYcWzwCyJ9
	 Km6/IwIKrerRSytADIgpWsR3IIQnc0Y9vwZn3oIUwOyaJj6jJohDfw050Zzq9BL7Vw
	 SC8oZHz09yIIzMZaii+FlRLJ5g94mf30SFmS7ASWLzClyJ+arWJiPWDA1kSCFxs/UE
	 Df0Qbhf5JFmKQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Chandra Seetharaman <sekharan@us.ibm.com>,
	James Bottomley <JBottomley@Parallels.com>,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 11/12] scsi: scsi_dh_rdac: Validate array_uniq_id_len against UNIQUE_ID_LEN
Date: Thu, 10 Dec 2026 13:11:20 +0000
Message-ID: <20261210131226.2354828-12-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210131226.2354828-1-lee@kernel.org>
References: <20261210131226.2354828-1-lee@kernel.org>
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

get_lun_info() copies inqp->array_uniq_id_len bytes from VPD page 0xC8
into the caller's UNIQUE_ID_LEN-byte array_id stack buffer without
checking the device-supplied length.  A target returning a length larger
than UNIQUE_ID_LEN causes an out-of-bounds read and stack buffer
overflow.

Reject VPD page 0xC8 responses whose array_uniq_id_len exceeds
UNIQUE_ID_LEN.

Fixes: a53becc9a9db ("[SCSI] dh_rdac: Use WWID from C8 page instead of Subsystem id from C4 page to identify storage")
Closes: https://sashiko.dev/#/bug/linux-6da16e95-579c-43ab-b361-5e48e5ce5c18
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/scsi/device_handler/scsi_dh_rdac.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/scsi/device_handler/scsi_dh_rdac.c b/drivers/scsi/device_handler/scsi_dh_rdac.c
index 0986a6e2a6ae..7537862c211b 100644
--- a/drivers/scsi/device_handler/scsi_dh_rdac.c
+++ b/drivers/scsi/device_handler/scsi_dh_rdac.c
@@ -372,6 +372,8 @@ static int get_lun_info(struct scsi_device *sdev, struct rdac_dh_data *h,
 		if (inqp->page_id[0] != 'e' || inqp->page_id[1] != 'd' ||
 		    inqp->page_id[2] != 'i' || inqp->page_id[3] != 'd')
 			return SCSI_DH_NOSYS;
+		if (inqp->array_uniq_id_len > UNIQUE_ID_LEN)
+			return SCSI_DH_NOSYS;
 		h->lun = inqp->lun[7]; /* Uses only the last byte */
 
 		for(i=0; i<ARRAY_LABEL_LEN-1; ++i)
-- 
2.56.1.987.g2ec0ab4260-goog

