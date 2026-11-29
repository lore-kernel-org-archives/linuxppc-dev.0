Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B934D606A325
	for <linuxppc-dev@archiver.kernel.org>; Sun, 29 Nov 2026 19:00:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mifw5pSP
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jcxLM5cXLz2y2T;
	Mon, 30 Nov 2026 06:00:27 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1795978827;
	cv=none; b=VXJHa3jPyKCNiPkXurG7SQiKnXbC/qHu20Eaf7wL2qQs2/tk3qC9TUBbYFPvRmp3kyMEczM9PxmTlQceWRr+PGOQbhuckCpVh5/EdaMAn2HZYjBx9I2+cQIchTxQDmKZ1MYlg9z9sPcIhXGvhuimLej98bCuGxv5JHgK4Mr9qb9N0lokJkejAUQlGCPp/Qy7o3gLot/67QLPHVfzQj0Ze13p53wmWb6Fj6wejU9nN8ZWVPir97MJhHqyOJ2TG4mkJCtr3rTrHztXUDnlUc2Dezqi++X93IfqUPRYEYCKyMUCq6BRRp4xYzUBcRXvkT+8WRcQ7iFEHHy5WOZekkXwNA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1795978827; c=relaxed/relaxed;
	bh=hHVvm9niXxAj/J8VYpwz01UOC4hvdSUPUCy+7OdEttg=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=HONIIXcInLqzFqI2hBPXknyzuQXtvmyJh/XCu2BNTp/7gEzHZbdsdcUlCFfn9LK82eJ8pVCMmEzMAKjiHovsNYR5JsSt3LOz/b7VSyWggSlWpBD+GGMyLwddfuotfRQF+CiU3j+5amThSDDZohCCU9GjHnzyVkw5l9FrUGUyulwWR/Qre+ZOcoQqgXJxYVFKhadCzgDYrud4w5FBp2B97E7V5VvMlqKFM4eul4t9vBGb+LGw3XjA6+nmFDdivryISy1gUaPSN8M/4frcsjdOOyL61EytOFJS7+DLAP/4WPIeWUpxptBo0H9o75cRuDyV0ILx52ehnzA6BHbx+cLPhw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mifw5pSP; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=sashal@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mifw5pSP;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=sashal@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jcxLM0ffvz2xGF
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 30 Nov 2026 06:00:27 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CA74D6181B;
	Sun, 29 Nov 2026 19:00:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D5A41F0089B;
	Sun, 29 Nov 2026 19:00:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795978823;
	bh=hHVvm9niXxAj/J8VYpwz01UOC4hvdSUPUCy+7OdEttg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Mifw5pSPI5xBvehyLziSvp+xb2XPhQNM4e6l7hzeuhcfLT/1uD61rN7L4bG1PZ/IU
	 3nhETP5QpszThNzsQJC8434LZ1bo0naqQy/aa4pmynYtrNr4CoNmkrvtqdJh/cEvQo
	 QegLMXcbb8oKjaQ1pCBWq0xvo4Uq9BkXEqjh+2NaB53gWu8YIlC9kGspWPu7Tv6Uwx
	 BCuzg+EPXhljfOOYm4GezqAkGJFDlYxaVR2tQyWLzv2yngZZUbxOInGg3LI/Rni6JM
	 QwmTHeEhGzfwTywM/sdn91VT6v05uDW7K3YK+jmBlG1XWTnkNrZwlbZKG3LhRDXHnS
	 i6QF1BaCInK9Q==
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
Date: Sun, 29 Nov 2026 13:59:42 -0500
Message-ID: <2026-11-28-1-daily-reply-0015@kernel.org>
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

This is an adapted backport of 4e67f504ee9d ("crypto: nx - fix
nx_crypto_ctx_exit argument") rather than the upstream diff: only
nx_crypto_ctx_skcipher_exit() changes. Could you get an ack from the
crypto/nx folks (Herbert, Eric or Breno) on the adapted version first?

-- 
Thanks,
Sasha

