Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796521105;
	b=NlD5A1TiXFSd92vyEczkdHsATMrsaHdlZfIGIAlcnXwvqjD0oJa5MTwHz/aT1yKt2LjU
	 2ymfO3TRZpy2lk3jXV9D7NeDnzH0v+YJojTewYRP4keYuvwf73LJT1Cw1fN3rkhbApICw
	 wUlGys5PHhgTeRvbnliJ99V2DX3O0s4h9y6eaZavim4VKHJc/SZgm+Ftibl+gvzGGOgeC
	 +v6A424V22IKSASnRAyUdQWr9X63pGqLDVFxYBUjhGAARw8QWaPy7IKQHUyqGyMB1N/m4
	 KKYk8+1QRzZ/2AX7mbJWwSpQBA25Gvs7/4NXRayKBm+IW9Nao5aigBGZsG2LU+D3JLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796521105;
	h=Received:DKIM-Signature:To:Cc:Subject:From:In-Reply-To:Message-ID:
	 References:Date:MIME-Version:Content-Type;
	bh=ZE6y8+ou/MBInRRyPyilRUOi4n1RNB68EwOcdEpd69M=;
	b=bBzrZTNgfJvh+7cmZ4oF5cYPy3wSSRBPqXumnJFEeEMQshjcPTfJjkIS16ZGoLUzaO5R
	 F8ol7rbJnvS7trVQgKDGtuDUpAe3Ggd6/nWRGukx1+dEaZAT+ooDcAclGGNxQmXmz9jwX
	 OXHpB+8Ujk74LC38ePOwE0CzQdeNuizHEUCrb66w8Ca4ymWqg12S9rZWXpw1Lpa+wsJRw
	 hRSBx1HaMasBlkWyULE97dZn4wzF7CiRs2dOeg8CasukxVL99DSG5DF9iym69fj6Ohf8a
	 7WRYBeKO5QzAhzks3IjQEEEzEiqGXv4mmFQxiG6bxaiZnESQWmDjoev2hwH5tTJrxdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FYKosrtQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB94C606A31F;
	Sun,  6 Dec 2026 01:38:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FYKosrtQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83E9F1F0092B;
	Sun,  6 Dec 2026 01:38:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796521104;
	bh=ZE6y8+ou/MBInRRyPyilRUOi4n1RNB68EwOcdEpd69M=;
	h=To:Cc:Subject:From:In-Reply-To:References:Date;
	b=FYKosrtQrRNcTuFV9AiGUts3esFe7ZONH8nMQCrJXv2jf8gLSoAVYu2fMZPgqd8/1
	 JRgx6H3rzh7q9Lg4HGJIGGzMDpSrb83LZflpRKJ45D7FiKw1txijOBYT1uHvoOF2DV
	 VmdZ0pMLcIDeSf8QHOfl9F88iemYi/2EF9WOZ+vtNLNudg55ysaABj+vjTYMK0zdPG
	 KjVkER274G8Q64kDfWzU7o0Sd1aH5uebcoKXejBMtkHybQaId8M1mksDsaoqBKR0ry
	 gtNHt6/x7JEr/YQpq2qDne8n35sw+bOhHBY/Cej82XKvD2BdgZen1fp1P8p/Qjfn6j
	 NtjEBDSeEnQHg==
To: Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: "Martin K. Petersen" <mkp@kernel.org>,  Mike Christie
 <michael.christie@oracle.com>,  linux-scsi@vger.kernel.org,
  target-devel@vger.kernel.org,  linux-kernel@vger.kernel.org,
  stable@vger.kernel.org
Subject: Re: [PATCH] scsi: target: alua: Hold tg_pt_gp_lock across the RTPG
 size check
From: "Martin K. Petersen" <mkp@kernel.org>
In-Reply-To: <20261111-bug-target-rtpg-oob-v1-1-1c6b9cfb6831@linux.dev>
Message-ID: <yq1qzfvdw8o.fsf@mail.kernel.org>
References: <20261111-bug-target-rtpg-oob-v1-1-1c6b9cfb6831@linux.dev>
Date: Sat, 05 Dec 2026 20:38:23 -0500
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


Qiliang,

> target_emulate_report_target_port_groups() checks that each target
> port group, with one descriptor per member port, fits in the
> allocation length, and then writes a descriptor for every LUN on the
> group's list.

Applied to 7.5/scsi-staging, thanks!

-- 
Martin K. Petersen
