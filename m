Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798438781;
	b=aDk4qgnCHHG9fXcZHJMjcsobonzHQzyVD+8uWfdn1+OYxNEcSEa1AUrTWBe524bTlcfi
	 OI2zEY4YfZHj4a9vP1lkxD6lgZNN3w/gqYVkuBx9HXjULQxdLftSUALhDXb9ycBDq92YT
	 d8e48H/KXluq1akRO9Ov/ExUtVHzDjZfK6n2Pm7ehwsO6vH1teMQDXw6VUsC5mbHkZHfo
	 BeJ4loYA0y/mCs4gd5IH0vC6RzF2Cvxrlo+HBZZfnK0Bm5CzgcFgJHZz8bEPQppM7lvbA
	 gx6AI+OlLVM/SoBo1f98/sVs0v2w5BcQjS188hSX+QQhJ7BWUe9N7K9Hq6e0V0N92JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798438781;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=u/fvjb+ui7KGLns4TnyUyd+AOeoxrS4hnJmxJz6TVuo=;
	b=PLxwpGfPTR5lQgMcqmGnuLkyTdTY80qgM1uHC86FirJDLKH3zK2Fo7YX7jHo+x+iWpw+
	 ud3iR1Nj8ozwCaCqrcHGVCfBuQj4Kjl0B/JCJILK8vmTLfMUZrYIVxohknLq+cbpwqS78
	 ketYtpIZv87gpqN5vyTaetKVd8wNSsgljTXgX4ggHrgEkg2Xe7i107WVqtbafb+Njhm/W
	 DMQV1x4iDqe/kBTpy5lsPkB8cdDx++NeB37WaH8+GbehPVoa2kO3VI45K6hE5DaUzXlND
	 4L3HHVThvOOXn1Vdi45xLpZ7HMuNfo2aFODIzLldTNGo6d9wR0UMWLjhM1W4zK6cPbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MR4esV6g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4810606A31F;
	Mon, 28 Dec 2026 06:19:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MR4esV6g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C8611F000D9;
	Mon, 28 Dec 2026 06:19:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798438781;
	bh=u/fvjb+ui7KGLns4TnyUyd+AOeoxrS4hnJmxJz6TVuo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=MR4esV6gEMXQqhV74A4z/RrSjqVsh1xQWYZTznShayhlOKj30shu8A1LaLP/9DypB
	 91GV+5Tr4Y/QkXvy7a5T4r/gyqXUkIfW829cNqJQmSUE0cuwxB7y47dfOpqC5ZsUvu
	 Wee0KpAX84DaiD56L+X0kkYhyC+eLmtZvDVoQhncswIXKmgMtHDJqE9sapoY4Lf3IA
	 QiDXzmPO6cOg0OyCY/rM3UKFCYrBiSrjjT4VMe1x96k/jfqTu3LuICAbwOelvup/pk
	 9ygL/Lz+nSop3bRj+LRHjr6ZxedH/Ic3EybuDM1E2HhF2kZfJdIYn6IIZTFiUg2mGZ
	 iJZksqKWmnUEg==
Message-ID: <59397ca0-f3b8-4ed2-a612-ea8d665f8992@kernel.org>
Date: Mon, 28 Dec 2026 15:19:38 +0900
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] scsi: leapraid: return -ENOMEM when the PHY array
 allocation fails
To: Hezekiah Mogere Joseph Mayaka <hmjm081106@gmail.com>,
 Dongdong Hao <doubled@leap-io-kernel.com>,
 "James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K . Petersen" <mkp@kernel.org>
Cc: Hannes Reinecke <hare@kernel.org>, linux-scsi@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261227181803.125725-1-hmjm081106@gmail.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261227181803.125725-1-hmjm081106@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/28/26 03:18, Hezekiah Mogere Joseph Mayaka wrote:
> leapraid_internal_exp_add() returns -EPERM when allocating the
> expander PHY array fails. Return -ENOMEM instead, which is the error
> for a failed allocation.
> 
> Fixes: 5597088c9e79 ("scsi: leapraid: Add new SCSI driver")
> Signed-off-by: Hezekiah Mogere Joseph Mayaka <hmjm081106@gmail.com>

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>

-- 
Damien Le Moal
Western Digital Research
