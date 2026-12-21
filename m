Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8369606A333
	for <linuxppc-dev@archiver.kernel.org>; Mon, 21 Dec 2026 06:48:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TYywTmwn
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jt83m1pmxz2ybK;
	Mon, 21 Dec 2026 17:48:36 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797835716;
	cv=none; b=jz1ZxwbVkqHPIqobJ+c6Q42U34euOpoFfXWJSWPro8A2nWSSgW4JqgAF4wTMyChUOXM+7l2z9sAJldBpqXM6HLUFx2jrHAeKxTcVQylSband4Sb9w6jWl9xkrOwWnVMd3j7zKLpj9ciyh8Y9wEAHnC7dG9NgHXwvYMsOt0q7xj2h7SAVebPt0nLZNa+2OP2oJAEiXzAiEBaCxi2s31k8lmT+qPOsqQ98beDzPK0C2YRmppnhw0yYvnvdxOKl7l/Aq9k+Np4JvPeoFdwxXxFNQ8UralIP19mL0py2kp3gRasrT5n4qbmuDK1MwoQ+HnwhryZ0od+ji+m/BqRhXM5G4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797835716; c=relaxed/relaxed;
	bh=9X4i1saIk5A5MjGSnlye3INSTiqqpuoHsK9x/yIyjCQ=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=n4RI1aKTZVQ7p4KFuXe9wyTMsKu9BhO05hz/ckZM6mDe2rfpMWGAxaIemShmxTNE1bBxQn//TOdJvTF1wffIxErSYbSVM773b2JfM5ap7wieVPk3uRaUMAcm0H5r8VpQayo+0T2NuPCne5tQFVMF4OnM5tBOJn+3YuSoyd4AGyvSmwv04HWMzIHAt7lGId7nKWJjmhQCBh6x8+TAPOmSbwbvLV0qV7UahUAc/1Vfl+beuZ0FOUG27OYHPMAeYQxngxcCHpJPJ9cPo/1v4X+3JTYmICrkII2r/4CSYhS8dnD8T/fh7yCam8HOeHY7ToZBvkTJWRyL7N+AnSLFUwzd6w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TYywTmwn; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TYywTmwn;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=jarkko@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with UTF8SMTPS id 4jt83l4sDfz2yYs
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 21 Dec 2026 17:48:35 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 4B641611DD;
	Mon, 21 Dec 2026 06:48:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 6AA461F000D9;
	Mon, 21 Dec 2026 06:48:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797835713;
	bh=9X4i1saIk5A5MjGSnlye3INSTiqqpuoHsK9x/yIyjCQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TYywTmwn0l58fXHIkTyg1o8rrdNDoPR2soPGvd5f1TMWIed05en36mPIE4kgZKmPd
	 R6fLPbalpk5f+14TLmwJjWAFiZot6r2j3AM4ucHbvMx/KhdyqonsujZnoH9gjpdEp1
	 5cfhT1w+aHUDD22TrwSEm7bGD2x1bx335BqVKXuyOAHDiLvkELBEOLfagmJ5rkeIc5
	 JQsEcdiV7Nci7hRuanawc+ESv1bU3EKl191zgwqAL5q48wesRlteo9ZVf7qdLSaq4C
	 MQexmEMf6XWEIxe0P21Y0q/AkjkL6H1nFaxqGtKIE9/mV3EbDcjUeBnR7AglJaoCYr
	 v8HIK4CXq1KmQ==
Date: Mon, 21 Dec 2026 08:48:29 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: linux-integrity@vger.kernel.org
Cc: keyrings@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
	linux-security-module@vger.kernel.org,
	Ard Biesheuvel <ardb@kernel.org>, Arun Menon <armenon@redhat.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Eric Biggers <ebiggers@kernel.org>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	James Morris <jmorris@namei.org>,
	Jasob Gunthorpe <jason.gunthorpe@obsidianresearch.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Jonathan McDowell <noodles@meta.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Nicholas Piggin <npiggin@gmail.com>,
	Paul Moore <paul@paul-moore.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Siddharth Chintamaneni <sidchintamaneni@gmail.com>,
	Stefan Berger <stefanb@linux.vnet.ibm.com>,
	Stefano Garzarella <sgarzare@redhat.com>
Subject: Re: [PATCH 0/7] tpm: Unsorted collection of bug fixes
Message-ID: <ayjLvZi7qLw8uUuq@kernel.org>
References: <20261221061422.2218551-1-jarkko@kernel.org>
 <ayjJemnoihTr7HfF@kernel.org>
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
In-Reply-To: <ayjJemnoihTr7HfF@kernel.org>
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 08:38:53AM +0200, Jarkko Sakkinen wrote:
> On Mon, Dec 21, 2026 at 08:14:15AM +0200, Jarkko Sakkinen wrote:
> > OVERVIEW
> > ========
> > 
> > Gathered the patches from [1] and [2], with the excepton of tpm_tis
> > patches, which are low-hanging fruit perf tweaks. [3] is addressing
> > tpm_vtpm_proxy issues, including associated bug fixes.
> > 
> > BREAKDOWN
> > =========
> > 
> >   01-02 Drain callbacks and release resources on probe failure.
> >   03-04 Validate the NULL primary and the response session attributes.
> >   05    Check public_len before reading objectAttributes.
> >   06-07 Avoid redundant TPM_STS reads and defer the settling period
> >         until the next locality request.
> 
> No Sashiko issues.
> 
> > 
> > REFERENCES
> > ==========
> > 
> > [1] [PATCH v2 00/25] tpm: Refurbish tpm_transmit_cmd()
> >     https://lore.kernel.org/r/20261220023749.2382873-1-jarkko@kernel.org/
> > [2] [PATCH v5 00/38] KEYS: trusted: Embedded TPMKey policy
> >     https://lore.kernel.org/r/20261217235106.2732079-1-jarkko@kernel.org/
> 
> > [3] [PATCH v3 0/8] tpm: Refurbish the vTPM proxy driver
> >     https://lore.kernel.org/linux-integrity/20261220174406.2545901-1-jarkko@kernel.org/
> 
> Neither Sashiko issues in [3].

I'll send now stripped down tpm_transmit_cmd() refurbish, which now
depends neither on this nor [3] i.e., these series siblings, and
[2] depends on all three.

If that goes Sashiko clear, then all siblings are clear. If not,
I'll update it after new year.

I want to update only because I want these three branches in-sync
with this dependency structure before heading off to holidays.

Br, Jarkko

