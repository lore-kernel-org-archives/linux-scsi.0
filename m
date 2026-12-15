Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797306983;
	b=0mh/E5+zdZ5GGzD/g6PyEjW9G2vH/K/sCtYXSzir1VDDwJV3r6l/ZXeyc+d+dWuGQYnp
	 wFAzKbHlBKk3HFQQTfhMdqWczIvQf+wJzCmtNtHOrZY4CNrpdlqi1Z4vispSQBt00vTLE
	 uZB4Qc72q7MpcjS4UcsySzVCoMA55nCj2oC4qTTzagAvYquIO9snjDjlnystO7rixda4s
	 Wv7odGiswnbb198o06erofjVP8anA+qPkRkssRzq0owqVWTvpd3jQcWu3GOh6gueTTmhd
	 azBBnFaEOTZSVnw8VfHUTsuMO8bHBFirFCN5XlApZQN0vZWEszTiDvCq28LZqbqrfUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797306983;
	h=Received:DKIM-Signature:To:Cc:Subject:From:In-Reply-To:Message-ID:
	 References:Date:MIME-Version:Content-Type;
	bh=nxd9x68lji6wmvszldkDp8BFTfdxFoK70dmFuFlA6cM=;
	b=aO5tmBwl4BVoP1YmlzL30ppy6/JicqVzsuyXelhc4X8eB/CdlOQasbyMNOf7+u5Jy+wl
	 GI8CoPE/u5r/GJSS3rNHubo42nujTvSIIRlnBBlrjkAk9Ll5x8f2IR62gws4VNrRY+a4L
	 9DTdhoDZ4JcjcjYS9mOxvJ89DuUae9pY8BJTx4Lhit9AnPM26Kjm6R/CpjZFwRi+2J8MJ
	 u4b0D6gbznGqIsCjkkxxlnuTLtRpxJdXPjJlxiykRTXAs2CbHdMvw18PmQ/KrA+QVyYMv
	 SjwwKSOteklQdKP29itZkSSNu2FEfOdoa8zqwQ6WjDRwBDitIfbuymaNwv/7W2z25kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H2Eby04z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79AB8606A31D;
	Tue, 15 Dec 2026 03:56:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H2Eby04z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B42921F00936;
	Tue, 15 Dec 2026 03:56:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797306983;
	bh=nxd9x68lji6wmvszldkDp8BFTfdxFoK70dmFuFlA6cM=;
	h=To:Cc:Subject:From:In-Reply-To:References:Date;
	b=H2Eby04zrFkzmxvA7uQtZ0yp7N+or8C4nd/1dhpKyFxIGLpKNUWdVVc5pHRIL8EIV
	 2r6m94fj0CfumxqL/C9sjbcWJGpmh+13+09EJr0WiGltC3s+dbn8tRkqwpR6fHAMzW
	 3YD2nSFbRGfkrdyoI4BJmR1Ve35v3Y5XwUf5WBYaXOW6mF2ymbsiuGjgMYMPRdmB7w
	 XP+fWrDyl7l1dY9Ac/kn1XOmY78pjsTv01l6KWevm3Q46ois6M+rCjX1qLKdvyN039
	 99x38jxDPv/gH8jqo489okMzypxovxbsfwt2WBcxJh5TKwbCTgnITPfiZN/tsuPVqP
	 d2onpI48uhmMQ==
To: Ian Rogers <irogers@google.com>
Cc: Hannes Reinecke <hare@suse.com>,  "James E.J. Bottomley"
 <James.Bottomley@HansenPartnership.com>,  "Martin K. Petersen"
 <mkp@kernel.org>,  linux-scsi@vger.kernel.org,
  linux-kernel@vger.kernel.org,  llvm@lists.linux.dev,  Elkin Cruz
 <elkin@google.com>
Subject: Re: [PATCH v2] scsi: aic7xxx: Check ahc->flags instead of
 ahc->features for AHC_SCB_BTT
From: "Martin K. Petersen" <mkp@kernel.org>
In-Reply-To: <20261122045310.17980-1-irogers@google.com>
Message-ID: <yq11p7j5h9f.fsf@mail.kernel.org>
References: <20261122045310.17980-1-irogers@google.com>
Date: Mon, 14 Dec 2026 22:56:21 -0500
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


Ian,

> In ahc_linux_run_command(), the untagged queue throttling check tests
> '(ahc->features & AHC_SCB_BTT) == 0'. However, AHC_SCB_BTT (0x40000)
> is an ahc_flag bit stored in ahc->flags (and tested via ahc->flags at
> all 17 other sites across aic7xxx), whereas ahc->features has type
> ahc_feature where bit 0x40000 is AHC_MULTIROLE, which is never set on
> any controller.

Applied to 7.5/scsi-staging, thanks!

-- 
Martin K. Petersen
