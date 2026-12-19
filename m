Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680184;
	b=VzdNqCMCmKMKGgm0eGM0Q5kvhixfzyiH0TLDnqILr+o6W/55DigXLPpS7NZQMOt/8Xnv
	 bm5f+OkUllVl+iaLQJ4n6MvQXCYkX9cE6UjEyyyameiZ8vLGTX9a98q3SBXsVHIgx54lx
	 cdQDlh6lsK7sNjXEb0/95GkiAmzyiR3dILa8fzVFAfSUqvBUQKz9IVGZMmDMZA7cA/c84
	 EaKbs8/d8guStEf7VhzhcWE7Uorx6sXdVRYHvD/iDTdlme+z60vaYvwUBWnDQmu1g4l1X
	 8jCu3J+ohZrJYHSIBdzsWE8mY7MpspKNXL/V6iTN2uupgQ4E3rBATJX0b+VQEaDxnIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680184;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=VeqzpUcfn22+Ee6QrBLF0bJYg2kjz6KRcFOyx6RORm0=;
	b=ldDr7GO+ahSDrnZpjNI9O8qCGi5jwC28f1Nfmxq3x7BocM6lHt79q/v9R4MBqyWY6bYO
	 v1DM7+CI+3G7h2ww8pyJhPLFmnF23Yf+siRe0ZR4JkwH7d1fy+lDwe8OgkGwo203ABCL9
	 eCaS9sgXRuVbiEJvgeGTMVL3eS8UG1zizuRUo7Xjhgt7omhUVlimtkj2uKLUrUnZ137XX
	 WJ2/2oRZIfRvsUloLACuqOrgCoXhp+bFouAlX1Au7EtrxONZBYIgYWCLeHOklZPNrMOb5
	 WGM0ZeULXr15eOvTjyuH6NMTh/vOhciqBzBW4uil11ZbYKMApAwGL/NsU8ERJ+XuIZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tk1V2rnT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4C12606A32F
	for <linux-scsi@vger.kernel.org>; Sat, 19 Dec 2026 11:36:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tk1V2rnT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A261E1F000D9;
	Sat, 19 Dec 2026 11:36:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797680184;
	bh=VeqzpUcfn22+Ee6QrBLF0bJYg2kjz6KRcFOyx6RORm0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Tk1V2rnT48pcB/oZKCKc2XpFUqzfCWMVaf33lzxcACiAFIqzboVPuU9TIqywJdBiy
	 kp8XE6dmPXy2VxbyMybztit56dkrA0bKGUbgHX9xtmvaD/sZG/02DXGo4Mq2HPaywV
	 +X2iiCE4EPFPaIaQ5ahsfA+5mvIuaTtoDCwBD8Zm7rh8D+aL/WicYh/vm4JvqgiJcJ
	 8W8ilJASg7fMMcXnhkKsg0g10lPf7JaO+JRkdaJOn+IHuX52ZMbos2SEMcWTTyCArA
	 pgMfuzCyKjhYNh+ZwXdl6OoGV+0SaNtOTCsepyVYcLtlwH3gHetQ3X0V5IKpaCJidN
	 0MMfJHRVb9mrA==
From: Sasha Levin <sashal@kernel.org>
To: James Bottomley <James.Bottomley@HansenPartnership.com>
Cc: Anil Gurumurthy <anil.gurumurthy@qlogic.com>,
	Sudarsana Kalluru <sudarsana.kalluru@qlogic.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	linux-scsi@vger.kernel.org
Subject: Re: [PATCH] scsi: bfa: Don't run bfad_im_queuecommand() under the host lock
Date: Sat, 19 Dec 2026 06:36:22 -0500
Message-ID: <20261219113622.1532093-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <25cf03cfcd4b89d59e301157253a95134894b318.camel@HansenPartnership.com>
References: <20261218164810.3544404-1-sashal@kernel.org> <25cf03cfcd4b89d59e301157253a95134894b318.camel@HansenPartnership.com>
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

On Fri, Dec 18, 2026 at 01:00:46PM -0500, James Bottomley wrote:
> how carefully have you verified that it doesn't need the host lock?

By reading the code. I don't have the hardware, so it hasn't run on a
real adapter.

host_lock can't be what protects the adapter state here. Each bfad has
the base Scsi_Host plus one Scsi_Host per initiator vport, all sharing
this queuecommand, so only bfad_lock serialises it across them, and the
HAL calls in the function are made under bfad_lock.

fc_remote_port_chkready() does read rport state that the FC transport
changes under host_lock, but lpfc and qla2xxx read it unlocked too.

-- 
Thanks,
Sasha
