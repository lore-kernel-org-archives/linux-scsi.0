Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641135;
	b=FvOeD6AMhiyAKhF+cDcNwh0Pe4CqOstyv7uzk56Jn0mwte1SaFS1FaC8uFNKz9DmGCE8
	 6FXq69etbkZ5iIhb9TLVvTEYlEdUZiDUYeGMZpLjlYNlzIaahZCkmJAxIxrE3QCeDuHmJ
	 7TbcUdWw4rIHanw8yq77MzkW92dZXWDqOvv/yMqNMjOy7T/g2oI46IKt1QbzY2IpVvdOz
	 XJ26ce8b92a/EIHkz8IEr38Eetl5ML1xO03FPLp68pdQnwp0gAgsvY019OIwzyika8HnH
	 xhsTGkTEFvRpp6NrNC91bV3o46UqKKrEYznNMQZ6BUvBJxEF84kmzKXT8RX5lt2Sipg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641135;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=veZWSsk8lKd2AS31cVaHdvDPSDCqaZXqT7qnDcDG2mc=;
	b=JwY8/OGhKtMQ/aesX3WwNRlc+fxoomXmN8154bbLT2WhuzHBbpm64SuqZtUQvUFYJGJ4
	 kLvFPzU8Pvd6ZsdOIuBRkBbuSqrZlLpgCAdC07DZn8Mqosd7sAj89XWE7bezm7/o/2qTJ
	 ccJUG6DAeg82N5BvVWyjs8UbRbeidA+gTT/+FbWeS2AgMYgyM2ho9RCAJVID90XuEbUtS
	 J4jqDDmXAKriQHDcLvlSDud181kgKjhInITo089WkpayQccHWEIH3Af2K3hjo2+x8TIJX
	 /xt0j1dM/X64/66nuiYUguZfyz+TKX5JSbVhgLk4bjm949QjcEPi0y5IENbHlZ9k9Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R84Yuf9G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89004606A681;
	Mon,  7 Dec 2026 10:58:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R84Yuf9G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A03531F00936;
	Mon,  7 Dec 2026 10:58:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796641135;
	bh=veZWSsk8lKd2AS31cVaHdvDPSDCqaZXqT7qnDcDG2mc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=R84Yuf9GFTvQHclKrBcXmsHjsUquqe3Hzxa7W4R86cgK68dgA0v7xUEepo/Z6fVOY
	 i/9W0N3ie+C7Jbr0IZ0mC41/3aeeq0EEpYfFkP0oknD8bemArAntRAAL00HfjcQgIZ
	 ZZ/XnpxtL8RN0rgLkovW1J4XOV/jwh2xFZ2TlUnja/4l2kDB/Crq/LWZKp/ffjd8sC
	 uWcL6nKLqWWNi1cz+j4kHFYjBj6zeGYJdtg0gmILvWwD5x/l9RZoDodDS4NP7fbtcF
	 VRzEZf8Lgkk2bYI+67W3AHTcrFalxvIuCKwk/IkKUpGtBXifJ5OKpsg55oVY02UPxI
	 w8WXTMkd6gXOQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Chandra Seetharaman <sekharan@us.ibm.com>,
	James Bottomley <JBottomley@Parallels.com>,
	linux-scsi@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 09/10] scsi: scsi_dh_rdac: Validate array_uniq_id_len against UNIQUE_ID_LEN
Date: Mon,  7 Dec 2026 10:56:50 +0000
Message-ID: <20261207105742.2643076-10-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207105742.2643076-1-lee@kernel.org>
References: <20261207105742.2643076-1-lee@kernel.org>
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
index 742534c99386..063140697dda 100644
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
2.56.1.915.g69d5ec7298-goog

