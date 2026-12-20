Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31735606A325
	for <linuxppc-dev@archiver.kernel.org>; Sun, 20 Dec 2026 03:13:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nmbc7l2x
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jsRLX3c4Dz2yjq;
	Sun, 20 Dec 2026 14:13:56 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797736436;
	cv=none; b=ARylwe5EYGpfZx+QgGPu+qQJYRsYzKAtrhByoxSHdAXE+8fub4Oml4WnYstX1w9K86Zya8083eU+dMUkApUy4iVrIZEUtzdHjq9bh8BZWl7XkumNY42LKghXpZqqV5nsR4+5yVEdzxIdImcte6+8Pay7Hf83IJQgbx/GOsCWhO6OphzxtiARGBh9DpYhS9kUPGDI3oC37zZrrDyZWJE9Pn6XXiyBqT8+hr0TL5tfUte/8gKr+H6ro3AJ+h7yr9YYzEcL8Hx028jl1bx25/KsWX5PCmnRjI8g+RxSl/FHYF1DT/1qPypMj+U+7gnLq0vEVPZ/aQzenrjIuYq2JMnNWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797736436; c=relaxed/relaxed;
	bh=Un0stfPYpd0orDOw4zNXvrYrX8jVEn3YudMPh8FQFJw=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=Wu9juOo/wmXP9ZgRVqDwZLxHYU9Hr5RRpg9P9tJaPqAxBfxapURXoQ3kMZtzFlCLNJBM8Jiqb1845jFbIKkuwKT50mQY2Ut7TouX1aNUNVWFIlIYyL6Fuhf3g8NOPS29dMUFP8AZdytXE+uYYv9LjKshs9Gtq9HcQI5q7ZvVvYYJC1AxG3BvIGUG01Rj1zzTNvmydLTJzEQBeEo/FpOyUl5qIbuyyqaHkM7k2GrRXftczqjQkAUCEztOzrNko0MlfanPwA76/3mQMd9t6Cg5NXqlQwF7BMdGd2SvYuXeG+i6wh0SeWElnaevKF0NCks7/8TNP+wn2ivbKCukG+oxwA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nmbc7l2x; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nmbc7l2x;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jsRLW6yKQz2yjV
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 20 Dec 2026 14:13:55 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 0E3DA44823;
	Sun, 20 Dec 2026 03:13:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 66BD21F000D9;
	Sun, 20 Dec 2026 03:13:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797736433;
	bh=Un0stfPYpd0orDOw4zNXvrYrX8jVEn3YudMPh8FQFJw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Nmbc7l2x/2lwq+x5ycqk4SguPe+xESglkUL8mzzsXrBgQ+UtVJOhWyyCw0hCLbh0H
	 gUFV0wB4S2cxZ6AODlA5c/zYVxY/9ZSd1CswBhvZFSEUyCnUO4/76H2aeMZIJnelc0
	 TTldrdqvb0N3ZJC/oejHd0q61j5vWBMH85a2FipKbCNOg6hXkemZCXcOx7iWqkrHSO
	 e24EA21yszJyi+yrbMyOwp+xpdsakAFF/5GQTMSWIEqcA160aeAq/sRz5KZvm8FzCN
	 OyLlPeqblrOYEqw9tGdD9wxMDS/mhzxv1YEgRkCA6btjX1gxlpwSgWkAFSH9v8hOJP
	 lgGfmi4p2qSNQ==
Date: Sun, 20 Dec 2026 05:13:50 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: linux-crypto@vger.kernel.org, linux-hardening@vger.kernel.org,
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org,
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
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Stefan Berger <stefanb@linux.vnet.ibm.com>
Subject: Re: [PATCH v2 00/25] tpm: Refurbish tpm_transmit_cmd()
Message-ID: <aydH7m7mDJB3tE1J@kernel.org>
References: <20261220023749.2382873-1-jarkko@kernel.org>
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
In-Reply-To: <20261220023749.2382873-1-jarkko@kernel.org>
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 20, 2026 at 04:37:23AM +0200, Jarkko Sakkinen wrote:
> ...

I'll address all the remaining Sashiko issues quickly.

1. Should tpm2_read_public() be declared inside the CONFIG_TCG_TPM2_HMAC
   block with a matching static inline stub?

Yes.

2. Is the commit message in "tpm2-sessions: Drop TPM2_NAME_SIZE"
   accurate about updating struct tpm2_auth?

No.

This version is good to go.

Br, Jarkko


