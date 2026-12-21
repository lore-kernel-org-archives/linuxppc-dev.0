Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1819A606A334
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 08:38:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MW9zLURf
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtBVx4HLsz2yVP;
	Mon, 21 Dec 2026 19:38:49 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797842329;
	cv=none; b=SN++eh6BoEaDvSzTzLylfp50MQiFvhbmW/80pHEXNEdaI7w9X/AYtwfbUhrBKbY5CHp9Yybz+2sYCAECMTHeyCN/mWBDB1JoV8OWatdzqo8KeaEFPqL1+M9uMtVhDyUwgbGTOm3MwNLdKmu3DBDFU89w8If9V6ZvCfar37AzMxY58s9u96QBgdoN0nIQvSv8nAZhQlQ1GNE/T2gwj0A8kdmW/4uvRWD5KQNJ/dq0asXA62w4A3pBZnYfr/bRNWHNAfMbeEnj7/8XWRm/+1Uh+0iixWsrEncQfqHinyw0gMNmotEwD+RAwAjo0cAJ/0sIu4T8FzBZmZMEK4GEGGN8Wg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797842329; c=relaxed/relaxed;
	bh=mV8HDzySrEuF1mlCPnH2jcWu/YDh1hTG4+JX6l7vt10=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=U4+gsn9PnPXjzj6YHNOKEMhQUsURtAhl5v28YGo3niW0WRU4Ma58xAGyVmeJHL9q9qc85hE8eMeac9M5RfuBTWMeSQJZqKluhoRbfGNhai76c8bqq1t2Mlp/0J364wZ9gm33mAOhZi+jVdgZx5R186gsunwRuLZ2WIY8CkFcS7aIAf4TGWYxFOhRDhQojlQuTuv+irQC+wt7V4MI+kBIUkgyrlj4J6uaA26xQu6z6uqG6u5Nz6o47cmYTViQAhFxBxVisRXc26Kk+724GzGyBmOod4ujxV4S1Zrk3GQ5Z7wotvbbyUVz5LuPjCub6fbtQO4GEb4fRKrE6ljIC56mlA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MW9zLURf; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MW9zLURf;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jtBVw5bBgz2yTK
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 19:38:48 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 1E34660F25;
	Mon, 21 Dec 2026 08:38:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 421E91F000D9;
	Mon, 21 Dec 2026 08:38:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797842325;
	bh=mV8HDzySrEuF1mlCPnH2jcWu/YDh1hTG4+JX6l7vt10=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MW9zLURf0EbfWktNYDqSs+PBQ2FAMsK+ej9x3kesigtWdqjz3prB5I/Hgf8Hw9W3Y
	 bTvbRIDvv0c8XCphFGDCtuVQ5oj+DtBZ8xhDMEvqh5Icw6oaILqgFHPLGooxTuupZn
	 kKVLTwyCDiNyj1mnMuhDzVllkbgJrqae75w1GTLE88OjZ/31E5Kc2jxtzf5AwYCaTk
	 OCZFab3jhyjbhLvhMKXb9Y35CcXnCwhCGY1kDkpg3RtlXIMndd+bu4rOFVeYcnBNf0
	 JKWWDK39PVKYINyBYwcDSCMLpq0ZjAYd3UrA4qkuuyUTTMwh9AYpuh1ZpnRb6O1PX1
	 luC/m4h694aGg==
Date: Mon, 21 Dec 2026 10:38:42 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: keyrings@vger.kernel.org, linux-crypto@vger.kernel.org,
	linux-hardening@vger.kernel.org, linux-kernel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-security-module@vger.kernel.org,
	Ard Biesheuvel <ardb@kernel.org>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	James Morris <jmorris@namei.org>,
	Jasob Gunthorpe <jason.gunthorpe@obsidianresearch.com>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Jason Gunthorpe <jgg@ziepe.ca>, Kees Cook <kees@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Nicholas Piggin <npiggin@gmail.com>,
	Paul Moore <paul@paul-moore.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>
Subject: Re: [PATCH v4 00/17] tpm: Refurbish tpm_transmit_cmd()
Message-ID: <ayjlkqLAuprDmvQL@kernel.org>
References: <20261221073841.3407880-1-jarkko@kernel.org>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221073841.3407880-1-jarkko@kernel.org>
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 09:38:23AM +0200, Jarkko Sakkinen wrote:
> [1] [PATCH v3 0/8] tpm: Refurbish the vTPM proxy driver
>     https://lore.kernel.org/r/20261220174406.2545901-1-jarkko@kernel.org/
> [2] [PATCH 0/7] tpm: Unsorted collection of bug fixes
>     https://lore.kernel.org/r/20261221061422.2218551-1-jarkko@kernel.org/
[3] [PATCH v4 00/17] tpm: Refurbish tpm_transmit_cmd()
    https://lore.kernel.org/linux-integrity/20261221073841.3407880-1-jarkko@kernel.org/
[4] [PATCH v5 00/38] KEYS: trusted: Embedded TPMKey policy 
    https://lore.kernel.org/keyrings/20261217235106.2732079-1-jarkko@kernel.org/

[1], [2] and [3] are the most recent versions of the corresponding patch
sets and Sashiko did not report issues. They can be applied in any
order, and reviewed independently of each other.

There will be no further updates for [1], [2] and [3] until addressing
possible review feedback.

[4] has shrunk into:

	$ git log --oneline tpm2-refurbish..tpm2-policy|wc -l
	22

Br, Jarkko

