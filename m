Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798426629;
	b=4eGvl0QyMgJoGsYuhh82z4ya87M/k/qpOAawPskYOOYrVoG2/FW35mH16OeZf1ccAIPZ
	 3GMVvkO/HkYzVDEBfFPgKG0lXpcXRMKFeegtMKHbcCMIIDY8LXXo4obZoQE4YYUH3Cw5v
	 uKpjJ3wA2c/UV4Db2uDP9HCC0ue/uUTY6bg/OJ13gZwgfhbNjico/2lLuMXButPYtDRdX
	 JvvjTWnGGU+zRl9u6rkj5VEGjGU7CuvM5EG6xmKBp6rjIW3uk14lF5sbLnpF5hvJDDXMc
	 XpqMCKybv1N1J7xGFC93oc11qAOw3a3F2k757UGqujM2z0q8WEFGSonT0PD/BhrWGkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798426629;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tH9j8NexVDr+KFBRAJTmFpSiDRD0EQCiZ72H6tNkKjM=;
	b=r26va6HpXNxbXHqTuO9hM8ENsS9mwfDybIU4JnJK3QmZUCfKmnonSCmzDlK61sUgBsxx
	 wnSN0+UkteVgTTzWp2ajPKEkdP4jvo3iRWNLInWyxRwE5r97ezxCx+zPTfFp55nJ0PnCQ
	 LNlBfJIHrzGD34jxN9ZXCfBr8xRASIUVDF5EMD9cf4ziZBpZ+0dbloOYKMtL0JPg1AVbo
	 SjYfcB2YSxhJYGtDmcXNk9IDFlrBrEy7CdSM67ISugwVFDpkr1YehU7LPO3BA0a53t+xo
	 YksrFw2HZ5zE6E4t0BoNTqCvgbBr6TYiBPrXPz/O7odvWEVWGCCPOQF1oXYGbQv5Kug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OfiO5r1F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F89660A2621;
	Mon, 28 Dec 2026 02:57:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OfiO5r1F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE7FF1F000DC;
	Mon, 28 Dec 2026 02:57:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798426628;
	bh=tH9j8NexVDr+KFBRAJTmFpSiDRD0EQCiZ72H6tNkKjM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OfiO5r1FZDnnLJacBs/fObLq2MX9XEbN31ZDSnAFxQI/lTKEW/9a20+bjdW8pPmy+
	 /OAdonNDmbTkmyY9BIjZRuJ/GbkalA07YGe4H8MdfuQYj/75UuIsHady+6S+gKbfos
	 PBdejDsG1S/flYPPt4rbmtwZncIHZuUfH5gJ3MgodS2c7TRdZ55085nfWXHn9x0OC3
	 +XzXpb6jcsQ3+3qyy6ngTxKPgUptgz3epyjYw1K9LZwXgc+FhUbiixkOFyVDi+xNGX
	 8fxvT2wRYhKP0t8carmuKtLD6WBQaOAWFVbRQdC6RfOOPOYDmzYKBAjopl/FqeA3h6
	 cc2/lUfoQ4rTw==
From: "Martin K. Petersen (Oracle)" <mkp@kernel.org>
To: "James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	linux-scsi@vger.kernel.org,
	Nick Spooner <nicholas.spooner@seagate.com>
Cc: "Martin K . Petersen" <mkp@kernel.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	Hannes Reinecke <hare@suse.de>,
	linux-ide@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] scsi: core: Fix cdl_enable sysfs write reporting success on failure
Date: Sun, 27 Dec 2026 21:56:44 -0500
Message-ID: <179788642736.1776527.3969271084866476866.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209181739.10532-1-nicholas.spooner@seagate.com>
References: <20261209181739.10532-1-nicholas.spooner@seagate.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Wed, 09 Dec 2026 11:17:39 -0700, Nick Spooner wrote:

> When the MODE SELECT command issued by scsi_cdl_enable() fails with a SCSI
> error, scsi_mode_select() still returns a positive SCSI result value and
> scsi_cdl_enable() passes it back to the caller unchanged. The positive SCSI
> result ends up being reported to user space as the number of bytes written
> since sdev_store_cdl_enable() returns any non-zero value it gets from
> scsi_cdl_enable(). Therefore, the write appears to succeed even though the
> CDL state of the device was not changed.
> 
> [...]

Applied to 7.5/scsi-queue, thanks!

[1/1] scsi: core: Fix cdl_enable sysfs write reporting success on failure
      https://git.kernel.org/mkp/scsi/c/d4e1f3990cec

-- 
Martin K. Petersen
