Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796521997;
	b=A/Jr9t1DMnWsO4/xCM8hV7zwdjf8JYBIQmz19w1xdRDs/eb3d46aGDB0UhcS3b8WKrXF
	 mbuFIA61gnVDDe6BFpR153MofIB+MCPW1SvnmMaU8ADfa3WcJuf7YMoPBOIFOnWuclxK5
	 FCGGflE9Y1fwypvMs4E3nC+UBX4FcxuFVFmEehSJmQ7/35Ne8m/tn4UkWGyzu0Yltt20z
	 cYS8DruW2aTTceagaAqzHi3gV/H78aNTzxy092DCtDlJxQlUI9X38gX4T5ahm0y/G5KsH
	 hST5UQaofqiCyGxbNH48Ox3nRMG58ojUQyxw2gG61FRi/dIvn4YNVJaNB/GwmIAio2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796521997;
	h=Received:DKIM-Signature:To:Cc:Subject:From:In-Reply-To:Message-ID:
	 References:Date:MIME-Version:Content-Type;
	bh=AeWG0y60mIV7AAMIYwkbwYPb/VENq7MfijVB769QgjU=;
	b=xCQWeK2JLiRLlh6YJsIByOm96CaI7wGbwi3zD3Y4nUiN3HtEAoWw55wBoXwYT4aRod2g
	 Se0GzJdQZVgubROR/tvOPaGyfEEBUJ7b5FpT6T5ry46ks/S/CM+WBxom62tQ4900zWhl8
	 lqzvYdwmQj8vv7SljPpUgSiqKBhEkBHiaEyLbHD16tj8IhSYyiuArAUW8ZIxQ9ZUoGAIO
	 kv0qc/z1HMA0zN4hl3CGLKCpNZxTUl7aBDAJlqDJI8OT/irY3SJz2jigfiVmKgds0BmJ7
	 BGddqdGnbKW41A0BiO/1C2E7dwX7cJ4lquikTKhfmT3AsoiisY6gnIaAljcNe3CsiGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hw8D9JN+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD046606A31F;
	Sun,  6 Dec 2026 01:53:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hw8D9JN+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AD511F0093B;
	Sun,  6 Dec 2026 01:53:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796521997;
	bh=AeWG0y60mIV7AAMIYwkbwYPb/VENq7MfijVB769QgjU=;
	h=To:Cc:Subject:From:In-Reply-To:References:Date;
	b=hw8D9JN+Mj1pMJ6NU4S7U0diziOYniMh224zTXzrY8DYfwgFwvAL+9hmMLZf/tD9Y
	 VaR5vaodM2A3F8gRZnnUfnjYMY7Z1r6xSoVRb4dlDeNrbfWciKs3hpzLZ/EhUXoXzL
	 G0HEcNaK9ICRlWwnLttDOOE+r1YskeN7VxCl3jiDfz1gpYn9xooK3wauI3rxWZsBbI
	 ox2yaxgfFevaBEO57fjPAOvIrNke1usR5yONRl8vpY8PdnXAJZKwEmJWSrMC0a+HWO
	 v0fPPuTJoJsl2Wcj6Jm/9u2EbastI7G/SPThvfcLyQTyzPXRg+HSVN9n/YrRzo/CE6
	 XY11udPQ5Af/A==
To: Tuo Li <islituo@gmail.com>
Cc: kashyap.desai@broadcom.com,  sumit.saxena@broadcom.com,
  shivasharan.srikanteshwara@broadcom.com,
  chandrakanth.patil@broadcom.com,  James.Bottomley@HansenPartnership.com,
  mkp@kernel.org,  megaraidlinux.pdl@broadcom.com,
  linux-scsi@vger.kernel.org,  linux-kernel@vger.kernel.org
Subject: Re: [PATCH] scsi: megaraid_sas: Fix NULL pointer dereference in
 megasas_complete_cmd()
From: "Martin K. Petersen" <mkp@kernel.org>
In-Reply-To: <20261113162524.162899-1-islituo@gmail.com>
Message-ID: <yq1fqwbdvjw.fsf@mail.kernel.org>
References: <20261113162524.162899-1-islituo@gmail.com>
Date: Sat, 05 Dec 2026 20:53:16 -0500
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain


Tuo,

> MFI_CMD_LD_READ and MFI_CMD_LD_WRITE commands can be submitted through the
> management ioctl interface, where cmd->sync_cmd is set and cmd->scmd is
> NULL.

Applied to 7.5/scsi-staging, thanks!

-- 
Martin K. Petersen
