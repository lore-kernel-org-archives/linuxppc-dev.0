Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3E69606A334
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 13:48:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lgi6Qmyt
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jffHV4CW5z2yDc;
	Thu, 03 Dec 2026 00:48:54 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796219334;
	cv=none; b=QIOLqq4XIU6hHgn4KIwcl2fLzTtuyjtuLNoMS+yvtJRZsTHu4dn/yrBaihW+N0i7mVJMcjavqNculD/gsVhbY+ZPTKydIwpd8HB/o+33u78PJZ3cEZf4gytoKisvj0Qtv1PREnTRJ+9aMXKHsJgIBzHg86p3WScvRe0pD4Pb34s6ufaHGzkaatAeh15KmWyZfj8z+z3u0VpoLMTyORNmJNtIUuMYXAXzOld4JzqEJ/PgJQYoolhYmbBrjB+IitC4QrmNkd8yqqdw/1+Qa59EOjqaPodO0+QUJnxVGnq0BD+mhJgXadIxfAwmosQtUpwlNWrdcZhADHSSFvayxx72mg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796219334; c=relaxed/relaxed;
	bh=hNe2WncWjy+bUWJMch6g7qk4ZTkJoB56EUKynMKqbh8=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=dbbB+YA77n8anotSZwT6qpKbe5m7V46FGLgoOyBvaFkn/uR3y0PhtFOCj6ECROa25BHJO5sRrQVzCIIOC9TVbYGj12cswqeSMZsQFw0DUleEky6uKMi4+X+nrI4x/SvKvLw/mVkmH+KkLCMFBtnfGI/kju5dT9EqNZRw8ytvyTsF70opfwNufEdu6YwmFUAZ0zogdUfQuB00zLxc/Srf3ItnQGzvKXfhajMVdIuQde7h4w1ztWgY0IPut/wvlrOf7rynRg5VNmP7aRl7UVFPHzszH8dJQLaQr1P7FPu0ZQX0Rnd2m2TRBzl/BE/FxwTkzQPD5JW3HQ3da3n4ubm6Vg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lgi6Qmyt; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=sashal@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lgi6Qmyt;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=sashal@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jffHT5Z30z2yDD
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 00:48:53 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 10F2741419;
	Wed,  2 Dec 2026 13:48:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F0201F0089B;
	Wed,  2 Dec 2026 13:48:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219330;
	bh=hNe2WncWjy+bUWJMch6g7qk4ZTkJoB56EUKynMKqbh8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lgi6Qmytfb5Q1KojCrD8wvVZfMMKkCr8dH0a+X76lAZKFJJ7V5pXxKxdd/ysENK17
	 EE0+WNhTfV1tTWSkBaX7GzOzqpQG7dERuYSgzEUM6UO/TBQoooheEzwMDoz4TYf6JT
	 SSNf6rCFhJ6riy8/QtVHT3J8JnR4JUGICDRInZNR/J3KDtcNOOqbVELE+N1smKK6Rv
	 zRnp6WSsSbGRZAcxBFYMXungwN2IU+nVGtiz4Avh7Ii1KmSklo9QWADmxJhvq+uQ9v
	 mxHH2tUBfrDWJtvwg+ZX74t+UYaKlAeEVZiKFWjSJdBE4SNCIDNd3GqFvXeSr7NFJL
	 xhPhOlDSUeCgQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Sam James <sam@gentoo.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Eric Biggers <ebiggers@kernel.org>,
	leitao@debian.org,
	Nayna Jain <nayna@linux.ibm.com>,
	Paulo Flabiano Smorigo <pfsmorigo@gmail.com>,
	linux-crypto@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.12.y] crypto: nx - fix nx_crypto_ctx_exit argument
Date: Wed,  2 Dec 2026 08:48:15 -0500
Message-ID: <2026-12-01-1-daily-reply-0002@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261128-nx-612-v1-1-7610a67512f3@certik.com>
References: <20261128-nx-612-v1-1-7610a67512f3@certik.com>
X-Mailing-List: linuxppc-dev@lists.ozlabs.org
List-Id: <linuxppc-dev.lists.ozlabs.org>
List-Help: <mailto:linuxppc-dev+help@lists.ozlabs.org>
List-Owner: <mailto:linuxppc-dev+owner@lists.ozlabs.org>
List-Post: <mailto:linuxppc-dev@lists.ozlabs.org>
List-Archive: <https://lore.kernel.org/linuxppc-dev/>,
  <https://lists.ozlabs.org/pipermail/linuxppc-dev/>
List-Subscribe: <mailto:linuxppc-dev+subscribe@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-digest@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-nomail@lists.ozlabs.org>
Precedence: list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> [ adapted to 6.12.y: pass the skcipher tfm to the legacy exit helper ]

Queued for 6.12, thanks.

-- 
Thanks,
Sasha

