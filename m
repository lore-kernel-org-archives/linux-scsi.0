Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305677;
	b=vjXT9LFMJI+vrFN5XTnyvF7qF3zeAYW3BzlKS9WLBTeNCYmIHTYWkT+hpPVxihmktCjd
	 X1uleVgXq4gsZ9cyil2D4J8sH879P1w/ozCrv+HZndzL7GMY596DmZxU+PCDyG+Bs9u/4
	 i0867k7cKNquWw/CO/Zgx+yS6JfW33Oyg7mp0OgQlGRSIrbRGuG9wKZUAkxi9Nq2XxjjB
	 hNplkEfGC6CdjMvU1QaagKBuPj7pmhmn0fhWuZILlo7cMWlZtIMz3bJ4pkXqXMt708wck
	 kJE8MRlYMJoBWFXnlnbv57bv+wglKeOvwp51qf+8bheLSugHg3zEoa+LxrSdd7lQCfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305677;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=wLkcfjnctMJwQA0s/JUwHl6jnHg4JGWvmfDkdhv/tgA=;
	b=lfJXeh2birgprHi7cqofSSdagYDFgydYk++Gef4PZJOav1lTrrtj24XPXCVG+cthi7id
	 6ZW6Mqo9Uk2YmRAGgqGxA9mT0Wea7qPk132Vd0OxFmoTVlvicwIG52tBoNoSR+jK+w9yn
	 phlxtVH/t4GtXMAROW61ctt0UiaByj7PMBltwX7S/QUZODWC/uIlyPENnfvibLu+Bt5qX
	 MfJ6K+xRDilApWIHoAXPMhGv3WOWuHAgROBN4mR8klhpuSgLOXjFSy60CNeh3UmT2v6qZ
	 +uMRK2zabI1qfSV2pEJMjsuhXq90MR9R80e3+tUqVSA42YVkJGKcFR1wAECoePcYDEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GtdDQScT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD063606A322;
	Thu,  3 Dec 2026 13:47:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GtdDQScT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 887041F000C1;
	Thu,  3 Dec 2026 13:47:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305677;
	bh=wLkcfjnctMJwQA0s/JUwHl6jnHg4JGWvmfDkdhv/tgA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GtdDQScTlyukYZ0GJnjQSzl9+uYMjRjHIg+sI6QkJMkOJQ9NEB0ghP6PtqYmxkDeG
	 tsnsOpki+3QxsdTnwEtXfH8dW/JopzhLdNjKLbslH7LSiDxOTUYhfOEYp/K+eCCKpT
	 VdWRgDb30DPr1OobcKhYg9+P674/T6iZXK6M3T2S0VvwWPTiVkj/bU0asIzChlfgT4
	 /+aIA6vaTqksCbZ3+rVvoHMR3JnsKm7J5Ax15g9EVEMDvEtvrDQilY5eMaz/OFfhZL
	 T6r2gDIR8QN8SOJJOzagH2l7eB1RPa0dDA7i7G6gvAWqIV7XfFvu2T/UHPvXWMu0OZ
	 HqK7CxmFNqMNQ==
From: Sasha Levin <sashal@kernel.org>
To: "stable@vger.kernel.org" <stable@vger.kernel.org>
Cc: Sasha Levin <sashal@kernel.org>,
	Carlos Bilbao <carlos.bilbao@kernel.org>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	"Martin K. Petersen" <martin.petersen@oracle.com>,
	"target-devel@vger.kernel.org" <target-devel@vger.kernel.org>,
	"linux-scsi@vger.kernel.org" <linux-scsi@vger.kernel.org>,
	James Sawyer <jamessawyer@outlook.com>
Subject: Re: Request: 2f3835771dff ("scsi: target: iscsi: reject invalid size Extended CDB AHS") for 6.12.y and 6.18.y
Date: Thu,  3 Dec 2026 08:47:31 -0500
Message-ID: <2026-12-03-1-daily-reply-0003@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <DU4P194MB2971C69E19F58BC6E04576E9A74C2@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
References: <DU4P194MB2971C69E19F58BC6E04576E9A74C2@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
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

> Please consider 2f3835771dff ("scsi: target: iscsi: reject invalid size
> Extended CDB AHS") for 6.12.y and 6.18.y.

Queued for 6.18, 6.12, 6.6 and 6.1, thanks.

-- 
Thanks,
Sasha
