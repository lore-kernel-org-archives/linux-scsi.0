Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530698;
	b=yVxHFj7X7EFd5OKzez9DC3eOM6k4vFgHOXVbYiTRApDoqckeZoMWPJ/W9E2Aly/PksBd
	 zVBIc/Sbmvg4xBFRL0JsCvK4z8oEwWwSr5IAHIvuQmVrn6t3bFlBgghnkuOGduUuTDOrt
	 xx3r3rQswWlqAT3B0fZNr6vhdTwHLFz9jhw7vfv7gp0gHvuHoDLnh+/gT7HGhVDyyVArr
	 uLUDsmpUnTcZ3fwJx7EHJ55cV25ks3oFEfKJeYv4bL4FAh0/DcREs2/MnmE7FykWWGLhK
	 liFQfPYi06TbUpdXTgwRmSBZ51ICqCuYlTyzOVr8yGyeTn9MkXkWzoqPDleBQqXYx6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530698;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=7114l6d4CrIEDh9qrPidWKMnW5sm+RQaoo5kQxWuiQQ=;
	b=Tba15G4EjmShctOLTfKRjxoIE/DTvItMPnjqsQLLX6F/9aIJENaa3NpFIR85+3/FBQAV
	 ooSOSK5M0F5UL9zPe+dnsUcruMV/4maFni92PlTQTw6F/fI0rRu24WpDYKkOYlsgbsFhz
	 p0hlSFFq5IAYkssqUExtojBvoVd2aDnS89zMqz127mM9Tg42I8WRSZOG/Qeszg7eKmnkr
	 33jsXdATeLvBq8RoipMSWgUvD7dQSWrx0DJ4rX5sLwsOT4H5zGrkqB9Ax3EjeQiN4z3Yp
	 PjMDrBqneK8KX4eqdDfD+/3MGnkE8JZSjfLPXJLuuzvv84PacPQgz2caw87tQmql/3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LVi/wJux";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4E3E606A6A6;
	Thu, 17 Dec 2026 18:04:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LVi/wJux
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 047761F01549;
	Thu, 17 Dec 2026 18:04:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797530698;
	bh=7114l6d4CrIEDh9qrPidWKMnW5sm+RQaoo5kQxWuiQQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LVi/wJux60dJ2UYL8Il2vIfOFW1blacYjndo7hWFBWXtCC4AcBF/RuwWVCvvayVRo
	 otBZoXiSk5qh2bzf+8XbKYtgqP285qew3pyP55loW5GtlTBtZ6/DB5CamGzL8oFlxs
	 xFEe/TXhoArHURNYLF9vtaXshGanPAQ+iFBN+2nmmumBrYOsG8uxO5YVlP2i7zw8iW
	 vUHXf5gSb2C+F/GKf75Uhro9jw9yUJyKmpSpkeY+pbQUtdXU73ppKOFakK6U7VTNwK
	 u/s5rjO8sMnPnbK8xyHUFYNlv8NAf1F5+fNwhgc4iFg2F3jZWIcoYGHImrHfXHdpLZ
	 y+DxaIA8LSppA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	James Bottomley <JBottomley@Parallels.com>,
	Chandra Seetharaman <sekharan@us.ibm.com>,
	linux-scsi@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 11/12] scsi: scsi_dh_rdac: Validate array_uniq_id_len against UNIQUE_ID_LEN
Date: Thu, 17 Dec 2026 18:01:52 +0000
Message-ID: <20261217180314.3449707-12-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
In-Reply-To: <20261217180314.3449707-1-lee@kernel.org>
References: <20261217180314.3449707-1-lee@kernel.org>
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

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

v1 => v2:
 - Rebase onto scsi/for-next (no functional change)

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
2.98.0.rc1.278.g4ba0cf19fe-goog

