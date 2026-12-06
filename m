Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796524224;
	b=WDWti/8VYa1N71ML0uio2my8B+D1e8z4pE1m2PH2h9ZkwU0ZJNhn5cBTE2txm56Ho/xM
	 uLs+dWg0WyncKTbzZw8kDBN9CplE/qBz7YT8wOKNSxwQDTFYRy0Wa5bJBgAWJo+pD2jAm
	 t6r9v22IyFvPdr+2WB73gZwXFtbatalQiTifJhUAwlIp5S+0RW36oE0dHtO1dhVVsXngy
	 rVuZtqwN1dgAAjMfusMka67Bl3g03r1zGgkNPKGMc8lJp6si+TpQ9x5uwguwFJj0sjlMo
	 PMPMhn9+A2+gBhYe1zF0brD0REyoTGzd0vET5zxKZQDP4HFFjPgZy6245SUyWdyuC+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796524224;
	h=Received:DKIM-Signature:To:Cc:Subject:From:In-Reply-To:Message-ID:
	 References:Date:MIME-Version:Content-Type;
	bh=BbBI8q1PzHWqJxXeW7crnu7MOFZmYObgJmzDn7pBzHU=;
	b=IAJN4BHpGrE1eGWgLPa7kYdIQ+w1SIoQTf1WLZssSdmEIKRjkIljhZ3YezGYJj3amsGJ
	 zTdFrP2oAGem6uIzkJU7yn1/S/UJ1lXgYQ3VGKuGn0Ts6qgqeiNlpsvchTeo2m3nL267S
	 GnJTDKeKTWkvV0mqRFA4vX5zzJF3m8KSk4PO3GXIjwrxV2CLG8H3c3aMV7Ap7O+Q93J6L
	 X7qTTZX7uDDYrBhYhKkX3+ZRDNvZe7JyrZ/RqqU/8QnWLBY1G9hzNpsn4B/ubQbzUtWfC
	 nZawvOeFz16z/yJl/chz2BgQeUNcGucsw88jgQUsIT1k5RwPK8A9ymj4CzK9gpeu3gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LJdTKZEW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A568A606A332;
	Sun,  6 Dec 2026 02:30:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LJdTKZEW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40CA01F0093B;
	Sun,  6 Dec 2026 02:30:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796524224;
	bh=BbBI8q1PzHWqJxXeW7crnu7MOFZmYObgJmzDn7pBzHU=;
	h=To:Cc:Subject:From:In-Reply-To:References:Date;
	b=LJdTKZEWl97BctUG7ziqdpGl4j2xJy6fa+7ObWWrIekuh5OPRMuGgRwwOlW7H6QNC
	 zxGcb4Fe8rI7yTime6Z9VoQD4aYS2qJdNBno7scLYQI9cI5XFHDtomdauP140k+vf+
	 WwPlrae9D9ZIWnoTCp0r4ligfHBPSENwIgb/s36xB4GBJ+QHpDfZngcsB42wyycujR
	 kZwCdiD0cO03iQPqfNFZhdH2r0e8Sy3JnT8nbvbGjmhv3ScLQlE7J9Awv2cooDczhL
	 Ya9nK3Wh8sATNQJPtDmZ68BtEaUdR7wtQJodhflZoGZnHbMMQ4dOTRVR45J/MgvP65
	 emAFaGwqqzvVQ==
To: Andrew Stellman <bugs@stellman-greene.com>
Cc: "Martin K. Petersen" <mkp@kernel.org>,  Mike Christie
 <michael.christie@oracle.com>,  target-devel@vger.kernel.org,
  linux-scsi@vger.kernel.org
Subject: Re: [PATCH] scsi: target: iscsi: Free dropped Text commands on
 DataDigest errors
From: "Martin K. Petersen" <mkp@kernel.org>
In-Reply-To: <20261129135303.80812-1-bugs@stellman-greene.com>
Message-ID: <yq1se0bcf9p.fsf@mail.kernel.org>
References: <20261129135303.80812-1-bugs@stellman-greene.com>
Date: Sat, 05 Dec 2026 21:30:23 -0500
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


Andrew,

> At ErrorRecoveryLevel 1 and above, iscsit_handle_text_cmd() and
> cxgbit_handle_text_cmd() silently drop a Text Request whose DataDigest
> doesn't match. When the request starts a new exchange (TTT
> 0xffffffff), the receive path has already allocated a command and a
> session tag for it, but the drop path returns without linking the
> command to the connection or freeing it, so each such request leaks
> the command and its tag.

Applied to 7.5/scsi-staging, thanks!

-- 
Martin K. Petersen
